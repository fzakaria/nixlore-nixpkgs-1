From: "nicoonoclaste" <nicoonoclaste@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] snx-rs: 2.2.3 -> 2.9.0
Date: Sat, 25 Jan 2025 18:12:29 +0000
Message-ID: <376344.rc1929587101@nixpkgs.nixlore.dev>
In-Reply-To: <376344.rc1928718434@nixpkgs.nixlore.dev>
References: <376344@nixpkgs.nixlore.dev> <376344.rc1928718434@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/376344#discussion_r1929587101
X-GitHub-Login: nicoonoclaste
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

The issue is likely that the build sandbox doesn't have access to the network, FWIW.
