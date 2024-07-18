From: "erictapen" <erictapen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] visual-hexdiff: init at 0.0.53
Date: Thu, 18 Jul 2024 11:05:34 +0000
Message-ID: <327172.rc1682653085@nixpkgs.nixlore.dev>
In-Reply-To: <327172.patch.aef0614650a9@nixpkgs.nixlore.dev>
References: <327172@nixpkgs.nixlore.dev> <327172.patch.aef0614650a9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/327172#discussion_r1682653085
X-GitHub-Login: erictapen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/vi/visual-hexdiff/package.nix b/pkgs/by-name/vi/visual-hexdiff/package.nix
> @@ -0,0 +1,49 @@
> [...]
> +
> +  prePatch = ''
> +    substituteInPlace sel_file.c \
> +      --replace 'wprintw(win, txt_aide_fs[foo]);' 'wprintw(win, "%s", txt_aide_fs[foo]);'
> +  '';
> +
> +  patches = [
> +    (fetchpatch {

```suggestion
    # Some changes the debian/ubuntu developers made over the original source code
    (fetchpatch {
```
