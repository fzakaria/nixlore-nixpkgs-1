From: "ahoneybun" <ahoneybun@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cosmic-player: init at unstable-2025-01-14
Date: Thu, 16 Jan 2025 13:54:08 +0000
Message-ID: <373897.rc1918597365@nixpkgs.nixlore.dev>
In-Reply-To: <373897.rc1917570915@nixpkgs.nixlore.dev>
References: <373897@nixpkgs.nixlore.dev> <373897.rc1917570915@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/373897#discussion_r1918597365
X-GitHub-Login: ahoneybun
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/co/cosmic-player/package.nix b/pkgs/by-name/co/cosmic-player/package.nix
> @@ -0,0 +1,110 @@
> [...]
> +  meta = with lib; {
> +    homepage = "https://github.com/pop-os/cosmic-player";
> +    description = "Media player for the COSMIC Desktop Environment";
> +    license = licenses.gpl3Only;
> +    maintainers = with maintainers; [ ahoneybun ];
> +    platforms = platforms.linux;
> +    mainProgram = "cosmic-player";
> +  };

Otherwise it errors out:

```
aaronh@pop-os:~/Projects/NixOS/nixpkgs$ nix-build -A cosmic-player --max-jobs 1
error:
       … while evaluating a branch condition
         at /home/aaronh/Projects/NixOS/nixpkgs/lib/customisation.nix:303:5:
          302|     in
          303|     if missingArgs == { } then
             |     ^
          304|       makeOverridable f allArgs

       … while calling the 'removeAttrs' builtin
         at /home/aaronh/Projects/NixOS/nixpkgs/lib/attrsets.nix:647:5:
          646|     set:
          647|     removeAttrs set (filter (name: ! pred name set.${name}) (attrNames set));
             |     ^
          648|

       (stack trace truncated; use '--show-trace' to show the full, detailed trace)

       error: syntax error, unexpected '['
       at /home/aaronh/Projects/NixOS/nixpkgs/pkgs/by-name/co/cosmic-player/package.nix:106:36:
          105|     license = lib.licenses.gpl3Only;
          106|     maintainers = lib.maintainers; [ ahoneybun ];
             |                                    ^
          107|     platforms = platforms.linux;
```
