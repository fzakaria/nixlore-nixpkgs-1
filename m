From: "konradmalik" <konradmalik@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] difftastic: fix build on x86_64-darwin
Date: Mon, 03 Jun 2024 16:50:52 +0000
Message-ID: <316950.rc1624773134@nixpkgs.nixlore.dev>
In-Reply-To: <316950.rc1624748545@nixpkgs.nixlore.dev>
References: <316950@nixpkgs.nixlore.dev> <316950.rc1624748545@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/316950#discussion_r1624773134
X-GitHub-Login: konradmalik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/text/difftastic/default.nix b/pkgs/tools/text/difftastic/default.nix
> @@ -1,10 +1,18 @@
> [...]
>  , rustPlatform
>  , fetchFromGitHub
>  , testers
>  , difftastic
>  }:
>  
> +let
> +  mimallocPatch = fetchpatch {

good point, removed `name`, added comment and indicated when it was fixed and when we can remove the patch.
