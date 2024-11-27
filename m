From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rofi-wayland: add patch for niri
Date: Wed, 27 Nov 2024 11:47:46 +0000
Message-ID: <356106.rc1860520774@nixpkgs.nixlore.dev>
In-Reply-To: <356106.patch.460168f833ef@nixpkgs.nixlore.dev>
References: <356106@nixpkgs.nixlore.dev> <356106.patch.460168f833ef@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/356106#discussion_r1860520774
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/rofi/wayland.nix b/pkgs/applications/misc/rofi/wayland.nix
> @@ -19,6 +20,16 @@ rofi-unwrapped.overrideAttrs (oldAttrs: rec {
> [...]
>    };
>  
> +  patches = [
> +    # Fix use on niri window manager
> +    # ref. https://github.com/davatorium/rofi/discussions/2008
> +    # this was merged upstream, and can be removed on next release
> +    (fetchpatch {
> +      url = "https://github.com/lbonn/rofi/pull/130/commits/55425f72ff913eb72f5ba5f5d422b905d87577d0.patch";

```suggestion
      url = "https://github.com/lbonn/rofi/commit/55425f72ff913eb72f5ba5f5d422b905d87577d0.patch";
```
