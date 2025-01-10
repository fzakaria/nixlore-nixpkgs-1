From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] vimPlugins: update on 2025-01-10
Date: Fri, 10 Jan 2025 14:13:12 +0000
Message-ID: <372529.rc1910432122@nixpkgs.nixlore.dev>
In-Reply-To: <372529.rc1909645447@nixpkgs.nixlore.dev>
References: <372529@nixpkgs.nixlore.dev> <372529.rc1909645447@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/372529#discussion_r1910432122
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/vim/plugins/overrides.nix b/pkgs/applications/editors/vim/plugins/overrides.nix
> @@ -2593,13 +2593,7 @@ in
> [...]
> -    patches = [ ./patches/aider.nvim/fix-paths.patch ];
> -
> -    postPatch = ''
> -      substituteInPlace lua/aider.lua --replace-fail '@aider@' ${aider-chat}/bin/aider
> -      substituteInPlace lua/helpers.lua --replace-fail '@aider@' ${aider-chat}/bin/aider
> -    '';
> -    nvimRequireCheck = "aider";
> +    runtimeDeps = [ aider-chat ];

yes. I've had some trouble finding time to write the wrapper doc. I hope to do it next week but anyone feel free to beat me to it :)
