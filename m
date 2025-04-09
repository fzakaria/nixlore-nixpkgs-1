From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] zed-editor: 0.180.2 -> 0.181.5
Date: Wed, 09 Apr 2025 15:21:19 +0000
Message-ID: <396301.rc2035610008@nixpkgs.nixlore.dev>
In-Reply-To: <396301.patch.fcb15418b713@nixpkgs.nixlore.dev>
References: <396301@nixpkgs.nixlore.dev> <396301.patch.fcb15418b713@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/396301#discussion_r2035610008
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/livekit-libwebrtc/package.nix b/pkgs/by-name/li/livekit-libwebrtc/package.nix
> @@ -95,20 +95,34 @@ stdenv.mkDerivation {
> [...]
>        # Required for dynamically linking to ffmpeg libraries and exposing symbols
>        ./0001-shared-libraries.patch
>      ]
>      ++ lib.optionals stdenv.hostPlatform.isDarwin [
>        ./0002-disable-narrowing-const-reference.patch
> +    ]
> +    ++ lib.optionals stdenv.hostPlatform.isLinux [
> +      (fetchpatch {

```suggestion
      # <REASON TO INCLUDE THIS PATCH>
      (fetchpatch {
        name = "patch-name";
```
