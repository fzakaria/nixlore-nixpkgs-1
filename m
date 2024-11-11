From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wl-clicker: init at v0.3.1
Date: Mon, 11 Nov 2024 11:17:08 +0000
Message-ID: <330684.rc1836512287@nixpkgs.nixlore.dev>
In-Reply-To: <330684.patch.ff0d3ad15379@nixpkgs.nixlore.dev>
References: <330684@nixpkgs.nixlore.dev> <330684.patch.ff0d3ad15379@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/330684#discussion_r1836512287
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/wl/wl-clicker/package.nix b/pkgs/by-name/wl/wl-clicker/package.nix
> @@ -0,0 +1,50 @@
> [...]
> +    description = "Wayland autoclicker";
> +    longDescription = "Script for auto clicking at incredibly high speeds - user must be a part of `input` group to run.";
> +    homepage = "https://github.com/phonetic112/wl-clicker";
> +    license = lib.licenses.mit;
> +    maintainers = [ lib.maintainers.Flameopathic ];
> +    mainProgram = "wl-clicker";
> +    platforms = lib.platforms.linux;
> +    broken = stdenv.isLinux && stdenv.isAarch64;

```suggestion
    broken = stdenv.hostPlatform.isLinux && stdenv.hostPlatform.isAarch64;
```
