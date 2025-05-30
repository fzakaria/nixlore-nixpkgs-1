From: "chopper2000uk" <chopper2000uk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Brave installable web sites (Progressive Web App) are garbage collected unbeknowst to the user
Date: Fri, 30 May 2025 10:57:43 +0000
Message-ID: <270938.c2922027681@nixpkgs.nixlore.dev>
In-Reply-To: <270938@nixpkgs.nixlore.dev>
References: <270938@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/270938#issuecomment-2922027681
X-GitHub-Login: chopper2000uk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The problem might be that the `CHROME_WRAPPER` environment variable in `/opt/brave.com/brave/brave-browser` contains the absolute path:
```bash
export CHROME_WRAPPER="`readlink -f "$0"`"
```
I might be wrong, but I believe that this is used in the exec line of the PWAs `.desktop` files. So any updates with new versions or hashes of `brave` breaks those paths. Manually editing the exec line in those desktop files to use the relative `brave` app within the current search paths is overwritten and reverted when the PWAs update, again breaking those paths after the next `brave` package update.

The [chrome package](https://github.com/NixOS/nixpkgs/blob/master/pkgs/by-name/go/google-chrome/package.nix) has:
```bash
     --set CHROME_WRAPPER  "google-chrome-$dist" \
```
So maybe the `brave` package should do something similar and just use the relative application name as opposed to the absolute path?
