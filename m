From: "kirillrdy" <kirillrdy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] astro-language-server: 2.14.2 -> 2.15.0
Date: Tue, 08 Oct 2024 20:17:22 +0000
Message-ID: <347261.rc1792451534@nixpkgs.nixlore.dev>
In-Reply-To: <347261@nixpkgs.nixlore.dev>
References: <347261@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/347261#discussion_r1792451534
X-GitHub-Login: kirillrdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -3085,6 +3085,8 @@ with pkgs;
>  
>    artyFX = callPackage ../applications/audio/artyFX { };
>  
> +  astro-language-server = callPackage ../by-name/as/astro-language-server/package.nix { pnpm_8 = pnpm_9; };

```suggestion
  astro-language-server = callPackage ../by-name/as/astro-language-server/package.nix { pnpm = pnpm_9; };
```

also `pnpm` is `pnpm_9` so this whole thing can be dropped, and change `pnpm_8` to `pnpm` in package.nix
