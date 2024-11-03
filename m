From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] readsb: init at 3.14.1641
Date: Sun, 03 Nov 2024 19:47:19 +0000
Message-ID: <314706.rc1827053372@nixpkgs.nixlore.dev>
In-Reply-To: <314706.patch.b5248572c5e1@nixpkgs.nixlore.dev>
References: <314706@nixpkgs.nixlore.dev> <314706.patch.b5248572c5e1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/314706#discussion_r1827053372
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/re/readsb/package.nix b/pkgs/by-name/re/readsb/package.nix
> @@ -0,0 +1,74 @@
> [...]
> +  '';
> +
> +  meta = with lib; {
> +    description = "ADS-B decoder swiss knife";
> +    homepage = "https://github.com/wiedehopf/readsb";
> +    license = with licenses; [ gpl3Plus ];
> +    maintainers = with maintainers; [ wucke13 ];
> +    platforms = platforms.linux; # uses epoll, hence its linux only

```suggestion
  meta = {
    description = "ADS-B decoder swiss knife";
    homepage = "https://github.com/wiedehopf/readsb";
    license = with lib.licenses; [ gpl3Plus ];
    maintainers = with lib.maintainers; [ wucke13 ];
    platforms = lib.platforms.linux; # uses epoll, hence its linux only
```
