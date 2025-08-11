From: "liff" <liff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gradle_9: init at 9.0.0
Date: Mon, 11 Aug 2025 15:05:32 +0000
Message-ID: <421047.rc2267070738@nixpkgs.nixlore.dev>
In-Reply-To: <421047.patch.0de77985b71c@nixpkgs.nixlore.dev>
References: <421047@nixpkgs.nixlore.dev> <421047.patch.0de77985b71c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/421047#discussion_r2267070738
X-GitHub-Login: liff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -7252,10 +7252,12 @@ with pkgs;
>  
>    gradle_7-unwrapped = callPackage gradle-packages.gradle_7 { };
>    gradle_8-unwrapped = callPackage gradle-packages.gradle_8 { };
> +  gradle_9-unwrapped = callPackage gradle-packages.gradle_9 { };
>    gradle-unwrapped = gradle_8-unwrapped;

The default version of Gradle should be set to point to 9.0. This was also done on the [7 to 8 bump](https://github.com/NixOS/nixpkgs/pull/216307).
```suggestion
  gradle-unwrapped = gradle_9-unwrapped;
```
Some dependent packages will break, but those can be pinned to `gradle_8` as needed.

You’ll also need to run ` $(nix-build -A <pname>.mitmCache.updateScript)` on the packages that can work with 9.0, since their `deps.json` files contain dependencies bundled with Gradle.

For list of such packages, try:
```shell
$ git grep -l 'Gradle dependency lockfile'
```
