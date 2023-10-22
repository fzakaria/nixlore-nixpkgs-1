From: "vifino" <vifino@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] haproxy: 2.9.2 -> 2.9.3; Enable QUIC support
Date: Sun, 22 Oct 2023 17:56:03 +0000
Message-ID: <262401.rc1367945601@nixpkgs.nixlore.dev>
In-Reply-To: <262401.rc1367934634@nixpkgs.nixlore.dev>
References: <262401@nixpkgs.nixlore.dev> <262401.rc1367934634@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/262401#discussion_r1367945601
X-GitHub-Login: vifino
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/wolfssl/default.nix b/pkgs/development/libraries/wolfssl/default.nix
> @@ -6,73 +6,102 @@
> [...]
> +        "reproducible-build"
> +      ] ++ lib.optionals (defaultFlags) [
> +        "${variant}"
> +      ] ++ lib.optionals (defaultFlags && stdenv.hostPlatform.isx86) [
> +        # Enable AVX/AVX2/AES-NI instructions, gated by runtime detection via CPUID.
> +        "intelasm"
> +        "aesni"
> +      ] ++ lib.optionals (defaultFlags && stdenv.isAarch64 && stdenv.isDarwin) [

Yes, but only on some machines.
IIRC the aarch64-linux target is `armv8+a`, so the crypto extensions aren't there. As there is no detection, we can't assume they exist.
