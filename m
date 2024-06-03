From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Introduce 10.13 Libc
Date: Mon, 03 Jun 2024 18:08:18 +0000
Message-ID: <273012.rc1624862991@nixpkgs.nixlore.dev>
In-Reply-To: <273012.rc1624599888@nixpkgs.nixlore.dev>
References: <273012@nixpkgs.nixlore.dev> <273012.rc1624599888@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/273012#discussion_r1624862991
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/darwin/apple-source-releases/default.nix b/pkgs/os-specific/darwin/apple-source-releases/default.nix
> @@ -221,14 +221,20 @@ let
>    macosPackages_11_0_1 = import ./macos-11.0.1.nix { inherit applePackage'; };
>    developerToolsPackages_11_3_1 = import ./developer-tools-11.3.1.nix { inherit applePackage'; };
>  
> -  applePackage' = namePath: version: sdkName: sha256:
> +  applePackage'' = extra: namePath: version: sdkName: sha256:

Yeah, just a suggestion. All that partial application is changeable. Just noting that at five arguments, this is pretty unwieldy.
