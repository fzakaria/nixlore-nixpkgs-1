From: "kachick" <kachick@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] snx-rs: 3.1.2 -> 4.4.1
Date: Wed, 04 Jun 2025 18:42:52 +0000
Message-ID: <413854.rc2127220139@nixpkgs.nixlore.dev>
In-Reply-To: <413854.patch.d5b61902ea2e@nixpkgs.nixlore.dev>
References: <413854@nixpkgs.nixlore.dev> <413854.patch.d5b61902ea2e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/413854#discussion_r2127220139
X-GitHub-Login: kachick
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sn/snx-rs/package.nix b/pkgs/by-name/sn/snx-rs/package.nix
> @@ -45,19 +46,15 @@ rustPlatform.buildRustPackage rec {
> [...]
> -  postPatch = ''
> -    substituteInPlace $cargoDepsCopy/libappindicator-sys-*/src/lib.rs \
> -      --replace-fail "libayatana-appindicator3.so.1" "${libayatana-appindicator}/lib/libayatana-appindicator3.so.1"
> -  '';
> -
>    checkFlags = [
> -    "--skip=platform::linux::net::tests::test_default_ip"
> +    "--skip=platform::linux::net::tests::test_default_ip --skip=platform::linux::tests::test_xfrm_check"

```suggestion
    "--skip=platform::linux::net::tests::test_default_ip"
    "--skip=platform::linux::tests::test_xfrm_check"
```

nitpick (non-blocking): It might be clearer to split each argument into its own string within the list.
