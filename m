From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.skorch: disable package on darwin
Date: Sun, 08 Jun 2025 23:06:25 +0000
Message-ID: <415117.rc2134850485@nixpkgs.nixlore.dev>
In-Reply-To: <415117.rc2134849331@nixpkgs.nixlore.dev>
References: <415117@nixpkgs.nixlore.dev> <415117.rc2134849331@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/415117#discussion_r2134850485
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/skorch/default.nix b/pkgs/development/python-modules/skorch/default.nix
> @@ -96,5 +96,10 @@ buildPythonPackage rec {
>      changelog = "https://github.com/skorch-dev/skorch/blob/master/CHANGES.md";
>      license = lib.licenses.bsd3;
>      maintainers = with lib.maintainers; [ bcdarwin ];
> +    badPlatforms = [
> +      # Most tests fail with:
> +      # skorch/tests/callbacks/test_lr_scheduler.py

This was a mistake when I copied from my terminal.
Fixed.
