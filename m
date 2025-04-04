From: "rrbutani" <rrbutani@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [broken] livekit-libwebrtc: m114 -> 125-unstable-2025-03-24
Date: Fri, 04 Apr 2025 22:37:42 +0000
Message-ID: <396016.rc2029511544@nixpkgs.nixlore.dev>
In-Reply-To: <396016@nixpkgs.nixlore.dev>
References: <396016@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/396016#discussion_r2029511544
X-GitHub-Login: rrbutani
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/livekit-libwebrtc/package.nix b/pkgs/by-name/li/livekit-libwebrtc/package.nix
> @@ -95,20 +95,29 @@ stdenv.mkDerivation {
> [...]
>        })
>        # Required for dynamically linking to ffmpeg libraries and exposing symbols
>        ./0001-shared-libraries.patch
>      ]
>      ++ lib.optionals stdenv.hostPlatform.isDarwin [
>        ./0002-disable-narrowing-const-reference.patch
> +    ]
> +    ++ lib.optionals stdenv.hostPlatform.isLinux [

As best as I can tell the original source for this patch is [here](https://boringssl.googlesource.com/boringssl/+/c70190368c7040c37c1d655f0690bcde2b109a0d); maybe it's worth replacing this with something like:
```nix
fetchpatch {
  url = "https://github.com/google/boringssl/commit/c70190368c7040c37c1d655f0690bcde2b109a0d.patch";
  hash = "sha256-xkmYulDOw5Ny5LOCl7rsheZSFbSF6md2NkZ3+azjFQk=";
  stripLen = 1;
  extraPrefix = "third_party/boringssl/src/";
}
```
