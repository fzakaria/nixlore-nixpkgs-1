From: "Shavyn" <Shavyn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] snx-rs: 2.2.3 -> 2.9.0
Date: Fri, 24 Jan 2025 21:30:07 +0000
Message-ID: <376344.rc1929250506@nixpkgs.nixlore.dev>
In-Reply-To: <376344.rc1928718434@nixpkgs.nixlore.dev>
References: <376344@nixpkgs.nixlore.dev> <376344.rc1928718434@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/376344#discussion_r1929250506
X-GitHub-Login: Shavyn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sn/snx-rs/package.nix b/pkgs/by-name/sn/snx-rs/package.nix
> @@ -1,44 +1,63 @@
> [...]
> +  postPatch = ''
> +    substituteInPlace $cargoDepsCopy/libappindicator-sys-*/src/lib.rs \
> +      --replace "libayatana-appindicator3.so.1" "${libayatana-appindicator}/lib/libayatana-appindicator3.so.1"
> +  '';
> +
>    checkFlags = [
>      "--skip=platform::linux::net::tests::test_default_ip"
> +    "--skip=platform::linux::resolver::tests::test_detect_resolver"

It was already there when I tried to build an older version.

Trying to build the package with that flag commented out before squashing commits and submit it again. If it fails I'll report it upstream.

Thanks for pointing this out.
