From: "khaneliman" <khaneliman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] vimPlugins: update on 2025-01-10
Date: Fri, 10 Jan 2025 14:01:24 +0000
Message-ID: <372529.rc1910416682@nixpkgs.nixlore.dev>
In-Reply-To: <372529.rc1909645447@nixpkgs.nixlore.dev>
References: <372529@nixpkgs.nixlore.dev> <372529.rc1909645447@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/372529#discussion_r1910416682
X-GitHub-Login: khaneliman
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

Hmm... alright. So I should just recreate the patch until we can use this feature.
