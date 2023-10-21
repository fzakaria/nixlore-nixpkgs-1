From: "vifino" <vifino@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wolfssl: ASM/AES-NI/SP Math support; easier variant override
Date: Sat, 21 Oct 2023 19:23:01 +0000
Message-ID: <262594.rc1367785605@nixpkgs.nixlore.dev>
In-Reply-To: <262594.rc1367785483@nixpkgs.nixlore.dev>
References: <262594@nixpkgs.nixlore.dev> <262594.rc1367785483@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/262594#discussion_r1367785605
X-GitHub-Login: vifino
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/wolfssl/default.nix b/pkgs/development/libraries/wolfssl/default.nix
> @@ -6,73 +6,102 @@
> [...]
> +      '';
> +
> +      configureFlags = (map (o: "--enable-${o}") ([
> +        "reproducible-build"
> +      ] ++ lib.optionals (defaultFlags) [
> +        "${variant}"
> +      ] ++ lib.optionals (defaultFlags && stdenv.hostPlatform.isx86) [
> +        # Only gets used when available.

Yes, I will clarify.
