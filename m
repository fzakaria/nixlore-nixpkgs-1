From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] build-support/php: add more `passthru` attributes
Date: Fri, 19 Apr 2024 10:52:17 +0000
Message-ID: <305256.rc1572191944@nixpkgs.nixlore.dev>
In-Reply-To: <305256.rc1572152226@nixpkgs.nixlore.dev>
References: <305256@nixpkgs.nixlore.dev> <305256.rc1572152226@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/305256#discussion_r1572191944
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/php/build-composer-project.nix b/pkgs/build-support/php/build-composer-project.nix
> @@ -66,13 +66,18 @@ let
>          inherit composer composer-local-repo-plugin;
>          inherit (finalAttrs) patches pname src vendorHash version;
>  
> +        php = phpDrv;

OK for passing it to `buildComposerProject = callPackage ../build-support/php/build-composer-project.nix { };` Thanks!

But when it comes to `mkComposerRepository`, shouldn't it be inherited from `buildComposerProject` ?
