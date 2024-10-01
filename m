From: "mattpolzin" <mattpolzin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rio: Restrict test execution inside nixosTests for Linux devices
Date: Tue, 01 Oct 2024 18:29:01 +0000
Message-ID: <345722.rc1783317531@nixpkgs.nixlore.dev>
In-Reply-To: <345722.patch.08f10a21e393@nixpkgs.nixlore.dev>
References: <345722@nixpkgs.nixlore.dev> <345722.patch.08f10a21e393@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/345722#discussion_r1783317531
X-GitHub-Login: mattpolzin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/terminal-emulators/rio/default.nix b/pkgs/applications/terminal-emulators/rio/default.nix
> @@ -111,8 +111,9 @@ rustPlatform.buildRustPackage rec {
>        extraArgs = [ "--version-regex" "v([0-9.]+)" ];
>      };
>  
> -    tests = {
> -      test = nixosTests.terminal-emulators.rio;
> +    tests = lib.optionalAttrs stdenv.isLinux {

```suggestion
    tests = lib.optionalAttrs stdenv.buildPlatform.isLinux {
```
There was a (very recent) push to be more specific about what environment's platform is being checked with `isX` calls so cross compilation is at less of a deficit.
