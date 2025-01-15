From: "NovaViper" <NovaViper@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tmuxPlugins.tmux-which-key: init at 0-unstable-2024-06-08
Date: Wed, 15 Jan 2025 19:09:44 +0000
Message-ID: <372455.rc1917209665@nixpkgs.nixlore.dev>
In-Reply-To: <372455.rc1916086373@nixpkgs.nixlore.dev>
References: <372455@nixpkgs.nixlore.dev> <372455.rc1916086373@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/372455#discussion_r1917209665
X-GitHub-Login: NovaViper
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/tmux-plugins/tmux-which-key/default.nix b/pkgs/misc/tmux-plugins/tmux-which-key/default.nix
> @@ -0,0 +1,44 @@
> [...]
> +
> +  postPatch = ''
> +    sed -i -e 's|python3 |${python3}/bin/python3 |g' plugin.sh.tmux
> +  '';
> +
> +  preInstall = ''
> +    rm -rf plugin/pyyaml
> +    ln -s ${python3.pkgs.pyyaml.src} plugin/pyyaml

The upstream package [actually has a copy of pyyaml linked in it](https://github.com/alexwforsythe/tmux-which-key/tree/main/plugin), and the build script that it uses to create its configurations also [imports from that linked library](https://github.com/alexwforsythe/tmux-which-key/blob/1f419775caf136a60aac8e3a269b51ad10b51eb6/plugin/build.py#L10C1-L10C28). I included that in case that imported library would cause issues with the package building its configuration file (also I was following [another example of a nixpkgs package](https://github.com/alexwforsythe/tmux-which-key/pull/9/files#diff-4e3bd328e4c998f53b19da7639df45b2db63601be4b4343534880adfbeaa5840) that the repo includes).
