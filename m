From: "hraban" <hraban@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: emacs: fails to launch on macOS Sequoia 15.4
Date: Tue, 15 Jul 2025 21:29:35 +0000
Message-ID: <395169.c3075768441@nixpkgs.nixlore.dev>
In-Reply-To: <395169@nixpkgs.nixlore.dev>
References: <395169@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/395169#issuecomment-3075768441
X-GitHub-Login: hraban
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For me this is only available on nixpkgs-unstable, not stable nixpkgs-25.05-darwin:
```
$ nix run nixpkgs/nixpkgs-unstable#emacs --  --script /dev/stdin <<<'(message "%s" system-configuration-features)'
ACL GLIB GMP GNUTLS JPEG LIBXML2 MODULES NATIVE_COMP NOTIFY KQUEUE NS PDUMPER PNG RSVG SQLITE3 THREADS TIFF TOOLKIT_SCROLL_BARS TREE_SITTER WEBP XIM ZLIB
$ nix run nixpkgs/nixpkgs-25.05-darwin#emacs --  --script /dev/stdin <<<'(message "%s" system-configuration-features)'
ACL GLIB GMP GNUTLS JPEG LIBXML2 MODULES NOTIFY KQUEUE NS PDUMPER PNG RSVG SQLITE3 THREADS TIFF TOOLKIT_SCROLL_BARS TREE_SITTER WEBP XIM ZLIB
```
> I noticed `libarchive v3.8.0` is now available on the stable/unstable channels: https://search.nixos.org/packages?channel=unstable&show=libarchive&from=0&size=50&sort=relevance&type=packages&query=libarchive
>
>     * [nixpkgs/pkgs/by-name/li/libarchive/package.nix](https://github.com/NixOS/nixpkgs/blob/1fd8bada0b6117e6c7eb54aad5813023eed37ccb/pkgs/by-name/li/libarchive/package.nix#L36)
>
>
>                Line 36
>             in
>             [1fd8bad](/NixOS/nixpkgs/commit/1fd8bada0b6117e6c7eb54aad5813023eed37ccb)
>
>
>
>
>
>
>
>                  version = "3.8.0";
>
>     * [libarchive: 3.7.8 -> 3.8.0 #409300](https://github.com/NixOS/nixpkgs/pull/409300)
>
>
> I have re-enabled `withNativeCompilation = true:`, and Emacs installed successfully with native compilation 🎉
>
> ```
> system-configuration-features is a variable defined in emacs.c.
> 
> Value
> "ACL GLIB GMP GNUTLS JPEG LIBXML2 MODULES NATIVE_COMP NOTIFY KQUEUE NS PDUMPER PNG RSVG SQLITE3 THREADS TIFF TOOLKIT_SCROLL_BARS TREE_SITTER WEBP XIM ZLIB"
> ```
