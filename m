From: "addict3d" <addict3d@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gradle: add toolchain paths to gradle.properties
Date: Mon, 28 Apr 2025 16:23:26 +0000
Message-ID: <366929.c2835808079@nixpkgs.nixlore.dev>
In-Reply-To: <366929@nixpkgs.nixlore.dev>
References: <366929@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/366929#issuecomment-2835808079
X-GitHub-Login: addict3d
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @addict3d I finally got the changes to the new toolchains test merged. If you rebase on current master the test should be green even with your changes.

@britter Rebased it. When I run the package tests, I see this error:

```
building '/nix/store/3bgvf653qw616jgrz64k1srwi9vippys-detects-toolchains-from-nix-env.drv'...

building '/nix/store/s61i71fvrv14mphypqj0i6gnjr3rk6wm-equal-contents-can-build-and-run-a-trivial-java-application.drv'...
Checking:
can build and run a trivial Java application
expected /nix/store/ndkyj3146ybnzpg3fri3kmhh31pfis01-expected and actual /nix/store/2zxn7agbc2wrj55n1hx7lv95dz30l5a6-actual match.
OK

error: builder for '/nix/store/3bgvf653qw616jgrz64k1srwi9vippys-detects-toolchains-from-nix-env.drv' failed with exit code 1;
       last 1 log lines:
       > 
       For full logs, run 'nix log /nix/store/3bgvf653qw616jgrz64k1srwi9vippys-detects-toolchains-from-nix-env.drv'.
```

It seems like the check compares the full version string from the java.version property with only the major version:

`test 23.0.2 = 23`
