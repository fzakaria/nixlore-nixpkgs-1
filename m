From: "nullcubee" <nullcubee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lemurs: 0.3.2-unstable-2024-07-24 -> 0.4.0; use versionCheckHook
Date: Sun, 23 Feb 2025 01:55:43 +0000
Message-ID: <384243.rc1966648838@nixpkgs.nixlore.dev>
In-Reply-To: <384243.rc1966567449@nixpkgs.nixlore.dev>
References: <384243@nixpkgs.nixlore.dev> <384243.rc1966567449@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/384243#discussion_r1966648838
X-GitHub-Login: nullcubee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/le/lemurs/package.nix b/pkgs/by-name/le/lemurs/package.nix
> @@ -30,8 +30,6 @@ rustPlatform.buildRustPackage {
>  
>    passthru.tests.version = testers.testVersion {
>      package = lemurs;
> -    # Package version is now different from the version that lemurs reports itself as.
> -    version = "0.3.2";
>    };

Is there any particular reason that we should use versionCheckHook over testers.testVersion? I think I'll probably implement it anyways, but I'm just curious on the reasoning here.
