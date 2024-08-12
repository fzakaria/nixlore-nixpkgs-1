From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] libwacom{,-surface}: move tests to passthru, move to by-name, nixfmt, update all to 2.12.2
Date: Mon, 12 Aug 2024 20:13:17 +0000
Message-ID: <334218.rc1714316336@nixpkgs.nixlore.dev>
In-Reply-To: <334218.patch.dbdbd72fc67f@nixpkgs.nixlore.dev>
References: <334218@nixpkgs.nixlore.dev> <334218.patch.dbdbd72fc67f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/334218#discussion_r1714316336
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/libwacom/package.nix b/pkgs/by-name/li/libwacom/package.nix
> @@ -0,0 +1,94 @@
> [...]
> +  doCheck = false;
> +  mesonFlags = [
> +    testsDisabled
> +    "--sysconfdir=/etc"
> +  ];
> +
> +  passthru = {
> +    tests = finalAttrs.finalPackage.overrideAttrs (prevAttrs: {

This would be much better achieved using an override with an explicit API rather than directly fumbling with derivation internals using overrideAttrs.

The previous iteration worked like that AFAICT but it used overrideAttrs + finalAttrs to build such an API upon an mkDerivation implementation detail (doCheck) which I consider a bad pattern.

Instead I'd put a `withChecks ? false` in the args up top and make the drv respond to that boolean. Then override in the passthru using the abstract .override API. Much better encapsulation that way.
