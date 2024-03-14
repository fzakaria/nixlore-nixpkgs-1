From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zsh-fzf-tab: 1.0 -> 1.1.1
Date: Thu, 14 Mar 2024 17:11:12 +0000
Message-ID: <295912.c1997944206@nixpkgs.nixlore.dev>
In-Reply-To: <295912@nixpkgs.nixlore.dev>
References: <295912@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/295912#issuecomment-1997944206
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks like it breaks on Linux now:

```
┏━ 1 Errors:
┃ error: build of '/nix/store/dk6yws6a158dikdni5281dzxgda89b0r-zsh-fzf-tab-1.1.1.drv' on 'ssh-ng://nix@vislor' failed: builder for '/nix/store/dk6yws6a158dikdni5281dzxgda89b0r-zsh-fzf-tab-1.1.1.drv' failed with exit code 1;
┃        last 25 log lines:
┃        > checking for wcslen... yes
┃        > checking for wcsncmp... yes
┃        > checking for wcsncpy... yes
┃        > checking for wcrtomb... yes
┃        > checking for wcwidth... yes
┃        > checking for wmemchr... yes
┃        > checking for wmemcmp... yes
┃        > checking for wmemcpy... yes
┃        > checking for wmemmove... yes
┃        > checking for wmemset... yes
┃        > configure: all functions found, multibyte support enabled
┃        > checking if the wcwidth() and/or iswprint() functions are broken... no
┃        > checking if the isprint() function is broken... no
┃        > checking if your system uses ELF binaries... yes
┃        > checking if we can use -rdynamic... yes
┃        > checking if your dlsym() needs a leading underscore... no
┃        > checking if environ is available in shared libraries... yes
┃        > checking if tgetent is available in shared libraries... yes
┃        > checking if tigetstr is available in shared libraries... yes
┃        > checking if name clashes in shared objects are OK... yes
┃        > checking for working RTLD_GLOBAL... yes
┃        > checking whether symbols in the executable are available... yes
┃        > checking whether executables can be stripped... yes
┃        > checking whether libraries can be stripped... yes
┃        > ./configure: line 15290: ./Src/Modules/fzftab.mdd: No such file or directory
┃        For full logs, run 'nix log /nix/store/dk6yws6a158dikdni5281dzxgda89b0r-zsh-fzf-tab-1.1.1.drv'.
```
