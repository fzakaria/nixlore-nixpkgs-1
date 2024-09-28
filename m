From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buildDubPackage: split into hooks and into importDubLock
Date: Sat, 28 Sep 2024 02:51:28 +0000
Message-ID: <344744.rc1779350117@nixpkgs.nixlore.dev>
In-Reply-To: <344744.rc1779279537@nixpkgs.nixlore.dev>
References: <344744@nixpkgs.nixlore.dev> <344744.rc1779279537@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/344744#discussion_r1779350117
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/dlang/builddubpackage/hooks/dub-build-hook.sh b/pkgs/build-support/dlang/builddubpackage/hooks/dub-build-hook.sh
> @@ -0,0 +1,13 @@
> +dubBuildHook() {
> +    runHook preBuild
> +    echo "Executing dubBuildHook"

`nix*Log` famili is a more or less recent addition to nixpkgs.
Ideally, all those `echo` calls should be changed by `nix*Log` ones.

Shameless auto-promotion: https://github.com/NixOS/nixpkgs/pull/338789
