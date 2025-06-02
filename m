From: "jwiegley" <jwiegley@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: emacs: fails to launch on macOS Sequoia 15.4
Date: Mon, 02 Jun 2025 16:34:08 +0000
Message-ID: <395169.c2931518716@nixpkgs.nixlore.dev>
In-Reply-To: <395169@nixpkgs.nixlore.dev>
References: <395169@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/395169#issuecomment-2931518716
X-GitHub-Login: jwiegley
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I see; I was actually attempting to replace `ld64` with the patched version for the entire system build, which what led to the errors I discovered. So my concern mainly is that while this works for Emacs, does it work for everything? I'll have to dig further to find out why the `libarchive` and other builds failed, but I won't have time this week to do so.

On another note, I tried changing my definition so that it only uses your `ld64` for the Emacs build:
```
emacs30 =
  let
    pkgs' = pkgs.extend (final: prev: {
        ld64 = prev.ld64.overrideAttrs (o: {
          patches = o.patches ++ [./Dedupe-RPATH-entries.patch];
        });
      }); in
  (pkgs'.emacs30.override {
     withImageMagick = true;
     withNativeCompilation = true;
   }).overrideAttrs(attrs: rec {
     configureFlags = attrs.configureFlags ++ [
       "--disable-gc-mark-trace"
     ];
   });
```
Strangely, evaluation now uses 450+GB of RAM before being OOM-killed by the system.

Here is the definition in context: https://github.com/jwiegley/nix-config/blob/master/overlays/10-emacs.nix#L1105
