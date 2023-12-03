From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cmus: fix feature detection on darwin
Date: Sun, 03 Dec 2023 21:35:04 +0000
Message-ID: <271584.rc1413211624@nixpkgs.nixlore.dev>
In-Reply-To: <271584.patch.78018ef67e20@nixpkgs.nixlore.dev>
References: <271584@nixpkgs.nixlore.dev> <271584.patch.78018ef67e20@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/271584#discussion_r1413211624
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/cmus/default.nix b/pkgs/applications/audio/cmus/default.nix
> @@ -104,7 +104,15 @@ stdenv.mkDerivation rec {
> [...]
> -    (fetchpatch { url = "https://github.com/cmus/cmus/commit/07b368ff1500e1d2957cad61ced982fa10243fbc.patch"; hash = "sha256-5gsz3q8R9FPobHoLj8BQPsa9s4ULEA9w2VQR+gmpmgA="; })
> +    (fetchpatch {
> +      url = "https://github.com/cmus/cmus/commit/07b368ff1500e1d2957cad61ced982fa10243fbc.patch";
> +      hash = "sha256-5gsz3q8R9FPobHoLj8BQPsa9s4ULEA9w2VQR+gmpmgA=";
> +    })
> +    # function detection breaks with clang 16
> +    (fetchpatch {
> +      url = "https://github.com/cmus/cmus/commit/4123b54bad3d8874205aad7f1885191c8e93343c.patch";

```suggestion
      name = "clang-16-function-detection.patch";
      url = "https://github.com/cmus/cmus/commit/4123b54bad3d8874205aad7f1885191c8e93343c.patch";
```
