From: "JohnRTitor" <JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] monolith: 2.8.1 -> 2.8.3
Date: Sun, 17 Nov 2024 18:33:35 +0000
Message-ID: <340178.rc1845556172@nixpkgs.nixlore.dev>
In-Reply-To: <340178.patch.1fe651e76ca9@nixpkgs.nixlore.dev>
References: <340178@nixpkgs.nixlore.dev> <340178.patch.1fe651e76ca9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/340178#discussion_r1845556172
X-GitHub-Login: JohnRTitor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/backup/monolith/default.nix b/pkgs/tools/backup/monolith/default.nix
> @@ -6,32 +6,39 @@
> [...]
>    meta = with lib; {
>      description = "Bundle any web page into a single HTML file";
>      mainProgram = "monolith";
>      homepage = "https://github.com/Y2Z/monolith";
> -    license = licenses.unlicense;
> +    license = licenses.cc0;
> +    platforms = lib.platforms.unix;
> +    broken = stdenv.isDarwin;

```suggestion
    broken = stdenv.hostPlatform.isDarwin;
```
