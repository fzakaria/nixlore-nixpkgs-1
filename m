From: "ConnorBaker" <ConnorBaker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] no-broken-symlinks: restrict checks to symlinks pointing inside the store
Date: Fri, 24 Jan 2025 02:04:27 +0000
Message-ID: <376261.rc1927984256@nixpkgs.nixlore.dev>
In-Reply-To: <376261.rc1927970901@nixpkgs.nixlore.dev>
References: <376261@nixpkgs.nixlore.dev> <376261.rc1927970901@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/376261#discussion_r1927984256
X-GitHub-Login: ConnorBaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/test/stdenv/no-broken-symlinks.nix b/pkgs/test/stdenv/no-broken-symlinks.nix
> @@ -22,6 +22,10 @@ let
>      ln -s${if absolute then "r" else ""} "$out/valid" "$out/valid-symlink"
>    '';
>  
> +  mkValidSymlinkOutsideNixStore = absolute: ''
> +    ln -s${if absolute then "r" else ""} "/etc/my_file" "$out/valid-symlink"

I don't believe so, at least from what I understand from the man-page (https://man7.org/linux/man-pages/man1/ln.1.html)

> `ln [OPTION]... [-T] TARGET LINK_NAME`
> ...
> In the 1st form, create a link to `TARGET` with the name `LINK_NAME`.

```
$ ln -s /etc/coolstuff mylink
$ ls -la mylink 
lrwxrwxrwx 1 cbaker cbaker 13 Jan 23 18:03 mylink -> /etc/coolstuff
```
