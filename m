From: "pluiedev" <pluiedev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] protonup-rs: init at 0.9.0
Date: Fri, 30 May 2025 07:03:52 +0000
Message-ID: <412257.rc2115271109@nixpkgs.nixlore.dev>
In-Reply-To: <412257.patch.e5854a628897@nixpkgs.nixlore.dev>
References: <412257@nixpkgs.nixlore.dev> <412257.patch.e5854a628897@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/412257#discussion_r2115271109
X-GitHub-Login: pluiedev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pr/protonup-rs/package.nix b/pkgs/by-name/pr/protonup-rs/package.nix
> @@ -0,0 +1,36 @@
> [...]
> +    description = "A Rust app to Install and Update GE-Proton for Steam, and Wine-GE for Lutris";
> +    homepage = "https://github.com/auyer/Protonup-rs";
> +    changelog = "https://github.com/auyer/Protonup-rs/releases/tag/v${finalAttrs.version}";
> +    license = lib.licenses.gpl3;
> +    platforms = [
> +      "x86_64-linux"
> +      "aarch64-linux"
> +    ];

If there isn't any particular reason why it wouldn't build for other architectures (e.g. the package contains native binaries), then it's better to allow it to be built on all Linux platforms

```suggestion
    platforms = lib.platforms.linux;
```
