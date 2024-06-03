From: "toonn" <toonn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Introduce 10.13 Libc
Date: Mon, 03 Jun 2024 17:21:57 +0000
Message-ID: <273012.rc1624812468@nixpkgs.nixlore.dev>
In-Reply-To: <273012.rc1624599888@nixpkgs.nixlore.dev>
References: <273012@nixpkgs.nixlore.dev> <273012.rc1624599888@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/273012#discussion_r1624812468
X-GitHub-Login: toonn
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

We rely on partial application for the first two arguments so the best we could do is have an attrset for version, sdkName and sha256. Not sure that's worth it for a helper that is only used in the source release expressions.
