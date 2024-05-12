From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] testers.hasPkgConfigModules: fix bug in `versionCheck` handling
Date: Sun, 12 May 2024 19:52:32 +0000
Message-ID: <311069.rc1597703829@nixpkgs.nixlore.dev>
In-Reply-To: <311069.rc1597703655@nixpkgs.nixlore.dev>
References: <311069@nixpkgs.nixlore.dev> <311069.rc1597703655@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/311069#discussion_r1597703829
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/testers/hasPkgConfigModules/tester.nix b/pkgs/build-support/testers/hasPkgConfigModules/tester.nix
> @@ -45,7 +45,7 @@ runCommand testName {
>          if [[ "$moduleVersion" == "$version" ]]; then
>            echo "✅ pkg-config module $moduleName exists and has version $moduleVersion"
>          else
> -          echo "❌ pkg-config module $moduleName exists and has version $moduleVersion when $version was expected"
> +          echo "${if versionCheck then "❌" else "⚠"} pkg-config module $moduleName exists and has version $moduleVersion when $version was expected"
>            ((versionMismatch+=1))

It's tempting to add more info to the message, but that will just serve to distract whoever reads it, if we don't explain it, which is out of scope for this PR.
