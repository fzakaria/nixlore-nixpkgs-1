From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] kdenlive and octave: add to release-cuda
Date: Wed, 11 Jun 2025 17:56:34 +0000
Message-ID: <414778.rc2140769104@nixpkgs.nixlore.dev>
In-Reply-To: <414778.rc2136567667@nixpkgs.nixlore.dev>
References: <414778@nixpkgs.nixlore.dev> <414778.rc2136567667@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/414778#discussion_r2140769104
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/release-cuda.nix b/pkgs/top-level/release-cuda.nix
> @@ -90,13 +90,15 @@ let
>        gimp3 = linux;
>        gpu-screen-recorder = linux;
>        gst_all_1.gst-plugins-bad = linux;
> +      kdenlive = linux;

```
❯ nix build nixpkgs#kdenlive
error:
       … caused by explicit throw
         at /nix/store/vj980b72z6zb0yg6v0a7nzc9rcww3jmn-source/pkgs/top-level/aliases.nix:198:5:
          197|     name:
          198|     throw ''
             |     ^
          199|       The top-level ${name} alias has been removed.

       error: The top-level kdenlive alias has been removed.

       Please explicitly use kdePackages.kdenlive for the latest Qt 6-based version,
       or libsForQt5.kdenlive for the deprecated Qt 5 version.
```
