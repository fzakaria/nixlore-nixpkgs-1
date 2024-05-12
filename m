From: "nicoonoclaste" <nicoonoclaste@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] testers.hasPkgConfigModules: fix bug in `versionCheck` handling
Date: Sun, 12 May 2024 20:38:50 +0000
Message-ID: <311069.rc1597710153@nixpkgs.nixlore.dev>
In-Reply-To: <311069.rc1597703655@nixpkgs.nixlore.dev>
References: <311069@nixpkgs.nixlore.dev> <311069.rc1597703655@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/311069#discussion_r1597710153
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

I'd prefer more-uniform code, rather than more Bash codegen through text templating; would something like this be fine with you?
```suggestion
          echo "${if versionCheck then "❌" else "ℹ️"} pkg-config module $moduleName exists at version $moduleVersion != $version (drv version)"
          ((versionMismatch+=1))
```

The wording is more neutral, so it seems like a normal info message unless `versionCheck`
(the `versionMismatch` counter is unused unless `versionCheck`, but it's also easier to leave it in)
