From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Refactor flashprog
Date: Wed, 28 Feb 2024 22:19:50 +0000
Message-ID: <291897.rc1506733156@nixpkgs.nixlore.dev>
In-Reply-To: <291897.patch.306fe56f63d8@nixpkgs.nixlore.dev>
References: <291897@nixpkgs.nixlore.dev> <291897.patch.306fe56f63d8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/291897#discussion_r1506733156
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fl/flashprog/package.nix b/pkgs/by-name/fl/flashprog/package.nix
> @@ -0,0 +1,53 @@
> [...]
> +
> +  meta = with lib; {
> +    homepage = "https://flashprog.org";
> +    description = "Utility for reading, writing, erasing and verifying flash ROM chips";
> +    license = licenses.gpl2;
> +    maintainers = with maintainers; [ funkeleinhorn ];
> +    platforms = platforms.all;
> +    mainProgram = "flashprog";

```suggestion
    license = with lib.licenses; [ gpl2Plus ];
    mainProgram = "flashprog";
    maintainers = with lib.maintainers; [ funkeleinhorn ];
    platforms = lib.platforms.all;
```
