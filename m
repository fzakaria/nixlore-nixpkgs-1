From: "jwiegley" <jwiegley@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: emacs: fails to launch on macOS Sequoia 15.4
Date: Mon, 02 Jun 2025 23:30:14 +0000
Message-ID: <395169.c2932868797@nixpkgs.nixlore.dev>
In-Reply-To: <395169@nixpkgs.nixlore.dev>
References: <395169@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/395169#issuecomment-2932868797
X-GitHub-Login: jwiegley
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This definition attempts to build and fails due to the seemingly unrelated issue with `libarchive`:
```
ld64 = pkgs.ld64.overrideAttrs (old: {
  patches = old.patches ++ [./Dedupe-RPATH-entries.patch];
});

emacs30 =
  (pkgs.emacs30.override {
    withImageMagick = true;
    withNativeCompilation = true;
  }).overrideAttrs(attrs: {
    configureFlags = attrs.configureFlags ++ [
      "--disable-gc-mark-trace"
    ];
  });
```
This version consumes memory until being killed by the OS:
```
emacs30 =
  let pkgs' = pkgs.extend(_: prev: {
    ld64 = prev.ld64.overrideAttrs (old: {
      patches = old.patches ++ [./Dedupe-RPATH-entries.patch];
    })
  }); in
  (pkgs'.emacs30.override {
    withImageMagick = true;
    withNativeCompilation = true;
  }).overrideAttrs(attrs: {
    configureFlags = attrs.configureFlags ++ [
      "--disable-gc-mark-trace"
    ];
  });
```
I can't quite see the difference, but I've never tried using `extend` in this way before...
