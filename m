From: "hakan-demirli" <hakan-demirli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] surfer: init at v0.2.0
Date: Sun, 07 Jul 2024 00:55:36 +0000
Message-ID: <324637.rc1667519155@nixpkgs.nixlore.dev>
In-Reply-To: <324637.rc1667496098@nixpkgs.nixlore.dev>
References: <324637@nixpkgs.nixlore.dev> <324637.rc1667496098@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/324637#discussion_r1667519155
X-GitHub-Login: hakan-demirli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/su/surfer/package.nix b/pkgs/by-name/su/surfer/package.nix
> @@ -0,0 +1,71 @@
> [...]
> +  runtimeDependencies = [
> +    openssl
> +    wayland
> +    libxkbcommon
> +    libGL
> +    libX11
> +    libXcursor
> +    libXi

When I remove them and run surfer on Ubuntu Gnome X11 using NixGL I get:
```
Message:  called `Result::unwrap()` on an `Err` value: WinitEventLoop(NotSupported(NotSupportedError))
```

It works when I add the libs back.
