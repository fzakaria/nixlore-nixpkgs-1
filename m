From: "xiaoxiangmoe" <xiaoxiangmoe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] wtfutil: rename wtf to wtfutil
Date: Mon, 03 Mar 2025 11:56:47 +0000
Message-ID: <386150.rc1977383583@nixpkgs.nixlore.dev>
In-Reply-To: <386150.rc1976466727@nixpkgs.nixlore.dev>
References: <386150@nixpkgs.nixlore.dev> <386150.rc1976466727@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/386150#discussion_r1977383583
X-GitHub-Login: xiaoxiangmoe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/wt/wtfutil/package.nix b/pkgs/by-name/wt/wtfutil/package.nix
> @@ -25,24 +27,36 @@ buildGoModule rec {
> [...]
> +  '';
> +
>    postInstall = ''
>      mv "$out/bin/wtf" "$out/bin/wtfutil"
>      wrapProgram "$out/bin/wtfutil" --prefix PATH : "${ncurses.dev}/bin"
>    '';
>  
> +  doInstallCheck = false; # FIXME: ERROR Could not create the '~/.config/wtf/' directory.

@GaetanLepage @xokdvium 

```
nix-build -A wtfutil.tests  

this derivation will be built:
  /nix/store/cnwvhyw938a5qb7s5ijplchs29kfcff8-wtfutil-0.43.0-test-version.drv
building '/nix/store/cnwvhyw938a5qb7s5ijplchs29kfcff8-wtfutil-0.43.0-test-version.drv'...
HOME=$(mktemp -d) wtfutil -v returned a non-zero exit code.

ERROR Could not create the '~/.config/wtf/' directory.

Error: mkdir /var/empty: file exists
error: builder for '/nix/store/cnwvhyw938a5qb7s5ijplchs29kfcff8-wtfutil-0.43.0-test-version.drv' failed with exit code 1;
       last 5 log lines:
       > HOME=$(mktemp -d) wtfutil -v returned a non-zero exit code.
       >
       > ERROR Could not create the '~/.config/wtf/' directory.
       >
       > Error: mkdir /var/empty: file exists
       For full logs, run 'nix log /nix/store/cnwvhyw938a5qb7s5ijplchs29kfcff8-wtfutil-0.43.0-test-version.drv'.
```
