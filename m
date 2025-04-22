From: "kachick" <kachick@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dysk: platform meta declare linux support only
Date: Tue, 22 Apr 2025 13:28:34 +0000
Message-ID: <400833.rc2054122851@nixpkgs.nixlore.dev>
In-Reply-To: <400833.patch.25eeaba8a150@nixpkgs.nixlore.dev>
References: <400833@nixpkgs.nixlore.dev> <400833.patch.25eeaba8a150@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/400833#discussion_r2054122851
X-GitHub-Login: kachick
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/dy/dysk/package.nix b/pkgs/by-name/dy/dysk/package.nix
> @@ -38,5 +38,10 @@ rustPlatform.buildRustPackage rec {
>        koral
>      ];
>      mainProgram = "dysk";
> +    platforms = [
> +      "x86_64-linux"
> +      "aarch64-linux"
> +      "i686-linux"
> +    ];

How about using `lib.platforms.linux`?

```suggestion
    platforms = platforms.linux;
```
