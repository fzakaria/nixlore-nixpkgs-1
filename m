From: "nicoonoclaste" <nicoonoclaste@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] 010editor: init at 15.0.1
Date: Wed, 18 Sep 2024 08:14:50 +0000
Message-ID: <331313.rc1764603636@nixpkgs.nixlore.dev>
In-Reply-To: <331313.patch.f4be7b83f154@nixpkgs.nixlore.dev>
References: <331313@nixpkgs.nixlore.dev> <331313.patch.f4be7b83f154@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/331313#discussion_r1764603636
X-GitHub-Login: nicoonoclaste
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/_0/_010editor/package.nix b/pkgs/by-name/_0/_010editor/package.nix
> @@ -0,0 +1,106 @@
> [...]
> +  };
> +
> +  meta = {
> +    description = "Professional text and hex editor";
> +    homepage = "https://www.sweetscape.com/010editor/";
> +    license = lib.licenses.unfree;
> +    maintainers = with lib.maintainers; [ eljamm ];
> +    platforms = lib.platforms.darwin ++ (lib.intersectLists lib.platforms.linux lib.platforms.x86_64);

Based on filename, I'd expect the `Mac64` installer provide binaries for 64-bit macOS, whereas `platforms` here includes `i686-darwin` and `armv7a-darwin`

Either way, I suspect an [extensional] definition might be better here:
```suggestion
    platforms = [ "aarch64-darwin" "x86_64-darwin" "x86_64-linux" ];
```

[extensional]: https://en.wikipedia.org/wiki/Extensional_and_intensional_definitions
