From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] STC: init at 4.2
Date: Sat, 03 Aug 2024 01:08:15 +0000
Message-ID: <323686.rc1702424564@nixpkgs.nixlore.dev>
In-Reply-To: <323686.patch.b741cbd05bb9@nixpkgs.nixlore.dev>
References: <323686@nixpkgs.nixlore.dev> <323686.patch.b741cbd05bb9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/323686#discussion_r1702424564
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/st/STC/package.nix b/pkgs/by-name/st/STC/package.nix
> @@ -0,0 +1,54 @@
> [...]
> +    longDescription = ''
> +      A modern, user friendly, generic, type-safe and fast C99 container library:
> +      String, Vector, Sorted and Unordered Map and Set, Deque, Forward List, Smart Pointers, Bitset and Random numbers.
> +    '';
> +    homepage = "https://github.com/stclib/STC";
> +    license = licenses.mit;
> +    maintainers = with maintainers; [ steve-chavez ];
> +    platforms = platforms.unix;

(from overuses of `with lib;`)

```suggestion
    license = lib.licenses.mit;
    maintainers = with lib.maintainers; [ steve-chavez ];
    platforms = lib.platforms.unix;
```
