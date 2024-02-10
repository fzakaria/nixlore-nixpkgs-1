From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] paratest: init at 7.4.1
Date: Sat, 10 Feb 2024 15:14:15 +0000
Message-ID: <287791.rc1485162359@nixpkgs.nixlore.dev>
In-Reply-To: <287791.patch.37884dca3c83@nixpkgs.nixlore.dev>
References: <287791@nixpkgs.nixlore.dev> <287791.patch.37884dca3c83@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/287791#discussion_r1485162359
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pa/paratest/package.nix b/pkgs/by-name/pa/paratest/package.nix
> @@ -0,0 +1,28 @@
> +{ php, fetchFromGitHub, lib }:
> +
> +let
> +  phpPackage = php.withExtensions ({ enabled, all }: enabled ++ [ all.pcov ]);
> +in php.buildComposerProject (finalAttrs: {

I think this is enough, and you can remove the line `php = phpPackages;`.
```suggestion
in (php.withExtensions ({ enabled, all }: enabled ++ [ all.pcov ])).buildComposerProject (finalAttrs: {
```
