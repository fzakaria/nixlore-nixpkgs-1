From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] emacspeak: 58.0 -> 59.0
Date: Wed, 28 Feb 2024 21:34:25 +0000
Message-ID: <291953.rc1506692374@nixpkgs.nixlore.dev>
In-Reply-To: <291953.patch.cff27f18aa1a@nixpkgs.nixlore.dev>
References: <291953@nixpkgs.nixlore.dev> <291953.patch.cff27f18aa1a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/291953#discussion_r1506692374
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/em/emacspeak/package.nix b/pkgs/by-name/em/emacspeak/package.nix
> @@ -44,17 +47,21 @@ stdenv.mkDerivation rec {
> [...]
> -    platforms = platforms.linux;
> +    changelog = "https://github.com/tvraman/emacspeak/blob/${finalAttrs.src.rev}/etc/NEWS";
> +    license = with lib.licenses; [ gpl2Plus ];
> +    mainProgram = "emacspeak";
> +    maintainers = with lib.maintainers; [ AndersonTorres ];
> +    platforms = lib.platforms.linux;
> +    # Emacspeak requires a minimal Emacs version; let's use the broken flag
> +    broken = !(lib.versionAtLeast (lib.getVersion emacs) "29.1");

Nit: This would be more idiomatic

```suggestion
    broken = lib.versionOlder (lib.getVersion emacs) "29.1";
```
