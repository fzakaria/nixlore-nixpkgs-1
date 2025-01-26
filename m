From: "Shavyn" <Shavyn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] snx-rs: 2.2.3 -> 2.9.0
Date: Sun, 26 Jan 2025 15:51:22 +0000
Message-ID: <376344.rc1929806666@nixpkgs.nixlore.dev>
In-Reply-To: <376344.rc1928718434@nixpkgs.nixlore.dev>
References: <376344@nixpkgs.nixlore.dev> <376344.rc1928718434@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/376344#discussion_r1929806666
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

Thanks for your help. Fortunately it didn't fail when I commented that line out. So I think this can be resolved. Right?
