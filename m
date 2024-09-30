From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Uppaal: init at 5.0.0
Date: Mon, 30 Sep 2024 22:28:50 +0000
Message-ID: <345571.rc1781852984@nixpkgs.nixlore.dev>
In-Reply-To: <345571.patch.4e0b430f1465@nixpkgs.nixlore.dev>
References: <345571@nixpkgs.nixlore.dev> <345571.patch.4e0b430f1465@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/345571#discussion_r1781852984
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/up/uppaal/package.nix b/pkgs/by-name/up/uppaal/package.nix
> @@ -0,0 +1,88 @@
> [...]
> +    copyDesktopItems
> +  '';
> +
> +  meta = with lib; {
> +    description = "Integrated tool environment for modeling, validation and verification of real-time systems modeled as networks of timed automata, extended with data types (bounded integers, arrays, etc.).";
> +    homepage = "https://uppaal.org/";
> +    license = licenses.unfreeRedistributable;
> +    platforms = platforms.linux;

`platforms` is usually used to specify what the upstream software supports, while `broken` is meant to tell which platforms we currently don't support in nixpkgs.

```suggestion
    platforms = with platforms; linux ++ darwin ++ windows;
    broken = !(stdenv.hostPlatform.isLinux && stdenv.hostPlatform.isx86_64);
```
