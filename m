From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] curl: 8.5.0 -> 8.6.0, build with libpsl
Date: Wed, 31 Jan 2024 19:29:07 +0000
Message-ID: <285295.rc1473363942@nixpkgs.nixlore.dev>
In-Reply-To: <285295.patch.e6b37d5a61dd@nixpkgs.nixlore.dev>
References: <285295@nixpkgs.nixlore.dev> <285295.patch.e6b37d5a61dd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/285295#discussion_r1473363942
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/curl/default.nix b/pkgs/tools/networking/curl/default.nix
> @@ -120,6 +118,7 @@ stdenv.mkDerivation (finalAttrs: {
>        (lib.withFeature rtmpSupport "librtmp")
>        (lib.withFeature rustlsSupport "rustls")
>        (lib.withFeature zstdSupport "zstd")
> +      (lib.withFeature pslSupport "libpsl")

```suggestion
```
this gets autodetected when pslSupport is true. (added in 1e4864e29574992c4e51af7eafe8dc65f8181c3d) is there a reason to explicitly enable / disable it?
