From: "marcin-serwin" <marcin-serwin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] z-library-desktop: init at 3.1.0
Date: Mon, 22 Sep 2025 15:54:06 +0000
Message-ID: <399610.rc2369136309@nixpkgs.nixlore.dev>
In-Reply-To: <399610.patch.0576bbbc9ddd@nixpkgs.nixlore.dev>
References: <399610@nixpkgs.nixlore.dev> <399610.patch.0576bbbc9ddd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/399610#discussion_r2369136309
X-GitHub-Login: marcin-serwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/z-/z-library-desktop/package.nix b/pkgs/by-name/z-/z-library-desktop/package.nix
> @@ -0,0 +1,90 @@
> [...]
> +
> +  passthru.updateScript = ./update.rb;
> +
> +  meta = {
> +    homepage = "https://z-library.sk";
> +    description = "client for the online library Z-Library";
> +    license = lib.licenses.unfree; # Maintainers on AUR emailed the dev to confirm: https://pastebin.com/ss4Nr8pW
> +    platforms = lib.platforms.all;

It ships `amd64` library, on `aarch64-linux` it crashes on start:
```
App threw an error during load
Error: /nix/store/is31ahrnlb8yjsv9b33g4j2ch0paiz0p-z-library-desktop-3.0.0/opt/Z-Library/resources/app/node_modules/keytar/build/Release/keytar.node: cannot open shared object file: No such file or directory
```
```suggestion
    platforms = lib.platforms.x86_64;
```
