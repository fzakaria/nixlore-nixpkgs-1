From: "wucke13" <wucke13@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] imsprog: init at 1.4.1
Date: Tue, 09 Jul 2024 09:34:54 +0000
Message-ID: <312900.rc1670135301@nixpkgs.nixlore.dev>
In-Reply-To: <312900.rc1658857209@nixpkgs.nixlore.dev>
References: <312900@nixpkgs.nixlore.dev> <312900.rc1658857209@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/312900#discussion_r1670135301
X-GitHub-Login: wucke13
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/im/imsprog/package.nix b/pkgs/by-name/im/imsprog/package.nix
> @@ -0,0 +1,54 @@
> [...]
> +        --replace-quiet '/usr/bin/' "$out/bin/" \
> +        --replace-quiet '/usr/lib/' "$out/lib/" \
> +        --replace-quiet '/usr/share/' "$out/share/"
> +    done < <(grep --files-with-matches --null --recursive '/usr/' .)
> +  '';
> +
> +  preFixup = ''
> +    wrapProgram $out/bin/IMSProg_database_update \

To add to that: the last info box on https://nixos.org/manual/nixpkgs/stable/#qt-runtime-dependencies says:

> wrapQtAppsHook ignores files that are non-ELF executables.

However, an `ls` reveals that there is stil double-wrapping:

```console
$ ls -la result/bin/
.r-xr-xr-x 735k root  1 Jan  1970 .IMSProg-wrapped
.r-xr-xr-x 4,1k root  1 Jan  1970 .IMSProg_database_update-wrapped
.r-xr-xr-x  16k root  1 Jan  1970 .IMSProg_database_update-wrapped_
.r-xr-xr-x 160k root  1 Jan  1970 .IMSProg_editor-wrapped
.r-xr-xr-x  16k root  1 Jan  1970 IMSProg
.r-xr-xr-x  16k root  1 Jan  1970 IMSProg_database_update
.r-xr-xr-x  16k root  1 Jan  1970 IMSProg_editor
```

The culprit likely is that our new `wrap*AppsHook` implementation itself creates an ELF, that then gets wrapped by wrapQtAppsHook. Changing my custom wrapper from `preFixup` to `postFixup` solves the issue of double wrapping.
