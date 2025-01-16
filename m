From: "NovaViper" <NovaViper@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tmuxPlugins.tmux-which-key: init at 0-unstable-2024-06-08
Date: Thu, 16 Jan 2025 18:42:04 +0000
Message-ID: <372455.rc1919026734@nixpkgs.nixlore.dev>
In-Reply-To: <372455.rc1916086373@nixpkgs.nixlore.dev>
References: <372455@nixpkgs.nixlore.dev> <372455.rc1916086373@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/372455#discussion_r1919026734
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

Just confirmed my suspicion, if I took that entire line out then the configuration build script (used with home-manager or even manually calling the script) fails to execute because it imports the library (pyyaml.lib).
