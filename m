From: "ejiektpobehuk" <ejiektpobehuk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] anakron: init at 0.3.1
Date: Sat, 15 Mar 2025 20:08:38 +0000
Message-ID: <389852.rc1997279859@nixpkgs.nixlore.dev>
In-Reply-To: <389852.rc1997240245@nixpkgs.nixlore.dev>
References: <389852@nixpkgs.nixlore.dev> <389852.rc1997240245@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/389852#discussion_r1997279859
X-GitHub-Login: ejiektpobehuk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/an/anakron/package.nix b/pkgs/by-name/an/anakron/package.nix
> @@ -0,0 +1,39 @@
> [...]
> +
> +    # create fonts.dir so NixOS xorg module adds to fp
> +    mkfontdir "$d"
> +
> +    runHook postInstall
> +  '';
> +
> +  meta = with lib; {

I've addressed it by explicitly calling `lib`:
```
    license = lib.licenses.ofl;
    platforms = lib.platforms.all;
    maintainers = with lib.maintainers; [
```
