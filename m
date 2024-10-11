From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] darwin.locale: restore locale data
Date: Fri, 11 Oct 2024 07:49:05 +0000
Message-ID: <347817.rc1796565299@nixpkgs.nixlore.dev>
In-Reply-To: <347817.patch.48ae217cc56c@nixpkgs.nixlore.dev>
References: <347817@nixpkgs.nixlore.dev> <347817.patch.48ae217cc56c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/347817#discussion_r1796565299
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/darwin/apple-source-releases/adv_cmds/package.nix b/pkgs/os-specific/darwin/apple-source-releases/adv_cmds/package.nix
> @@ -76,25 +112,53 @@ mkAppleDerivation {
> [...]
>  
> -  postBuild = ''
> -    # Build the locales TODO
> -  '';
> +  buildPhase =
> +    ''
> +      ninjaBuildPhase
> +    ''

This is missing the `preBuild`/`postBuild` hooks. Is there a way to just put the `bmake` stuff in `postBuild`, or maybe we can make the hooks compose better somehow?
