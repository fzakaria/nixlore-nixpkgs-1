From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] libwacom{,-surface}: move tests to passthru, move to by-name, nixfmt, update all to 2.12.2
Date: Mon, 12 Aug 2024 20:33:53 +0000
Message-ID: <334218.rc1714337191@nixpkgs.nixlore.dev>
In-Reply-To: <334218.rc1714316336@nixpkgs.nixlore.dev>
References: <334218@nixpkgs.nixlore.dev> <334218.rc1714316336@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/334218#discussion_r1714337191
X-GitHub-Login: philiptaron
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

I considered doing it that way and went with the most simple thing, which was futzing with the inputs. I'd be happy to switch to `withChecks` or equivalent name.

As a matter of bikeshedding, `withChecks` is used once in [`glib`](https://github.com/NixOS/nixpkgs/blob/master/pkgs/development/libraries/glib/default.nix#L305). It uses the standard `doCheck` flag to turn on and off tests. I could do that.

No package uses `enableChecks`.

[wayland](https://github.com/NixOS/nixpkgs/blob/master/pkgs/development/libraries/wayland/default.nix#L11) and [systemd](https://github.com/NixOS/nixpkgs/blob/master/pkgs/os-specific/linux/systemd/default.nix#L162) both use `withTests`.

[libdicom](https://github.com/NixOS/nixpkgs/blob/master/pkgs/development/libraries/libdicom/default.nix#L35) uses just `doCheck`. I think I like that the most.
