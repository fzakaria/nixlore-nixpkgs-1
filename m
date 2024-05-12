From: "nicoonoclaste" <nicoonoclaste@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] testers.hasPkgConfigModules: fix bug in `versionCheck` handling
Date: Sun, 12 May 2024 20:41:58 +0000
Message-ID: <311069.rc1597710704@nixpkgs.nixlore.dev>
In-Reply-To: <311069.rc1597703655@nixpkgs.nixlore.dev>
References: <311069@nixpkgs.nixlore.dev> <311069.rc1597703655@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/311069#discussion_r1597710704
X-GitHub-Login: nicoonoclaste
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

I think it's useful to be notified regardless that some modules don't match the drv version number (for whatever reason)
If not, there's a much simpler change: moving the `[[ -z "$versionCheck" ]]` condition
