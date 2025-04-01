From: "misuzu" <misuzu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] strfry: init at 1.0.4
Date: Tue, 01 Apr 2025 15:45:27 +0000
Message-ID: <385587.rc2023129116@nixpkgs.nixlore.dev>
In-Reply-To: <385587.patch.e6b51c9110db@nixpkgs.nixlore.dev>
References: <385587@nixpkgs.nixlore.dev> <385587.patch.e6b51c9110db@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/385587#discussion_r2023129116
X-GitHub-Login: misuzu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/st/strfry/package.nix b/pkgs/by-name/st/strfry/package.nix
> @@ -0,0 +1,66 @@
> [...]
> +
> +  meta = {
> +    description = "Strfry: A nostr relay implementation in C++";
> +    homepage = "https://github.com/hoytech/strfry";
> +    mainProgram = "strfry";
> +    license = lib.licenses.mit;
> +    maintainers = with lib.maintainers; [ felixzieger ];
> +    platforms = lib.platforms.unix;

Doesn't build on darwin
```suggestion
    platforms = lib.platforms.unix;
    broken = stdenv.hostPlatform.isDarwin;
```
