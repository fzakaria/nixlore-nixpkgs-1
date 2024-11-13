From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] visual-hexdiff: init at 0.0.53
Date: Wed, 13 Nov 2024 15:06:46 +0000
Message-ID: <327172.rc1840529354@nixpkgs.nixlore.dev>
In-Reply-To: <327172.patch.aef0614650a9@nixpkgs.nixlore.dev>
References: <327172@nixpkgs.nixlore.dev> <327172.patch.aef0614650a9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/327172#discussion_r1840529354
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/vi/visual-hexdiff/package.nix b/pkgs/by-name/vi/visual-hexdiff/package.nix
> @@ -0,0 +1,50 @@
> [...]
> +# Fix compiler error that wants a string literal as format string for `wprintw`
> +  prePatch = ''
> +    substituteInPlace sel_file.c \
> +      --replace 'wprintw(win, txt_aide_fs[foo]);' 'wprintw(win, "%s", txt_aide_fs[foo]);'
> +  '';
> +
> +  patches = [
> +    # Some changes the debian/ubuntu developers made over the original source code

That doesn't explain anything about what the changes are
