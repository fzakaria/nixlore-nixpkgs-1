From: "Moraxyc" <Moraxyc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: darwin.linux-builder: Does not start on macOS 15.2
Date: Tue, 28 Jan 2025 04:43:37 +0000
Message-ID: <375907.c2617833929@nixpkgs.nixlore.dev>
In-Reply-To: <375907@nixpkgs.nixlore.dev>
References: <375907@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/375907#issuecomment-2617833929
X-GitHub-Login: Moraxyc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit


~~I have successfully run qemu on aarch64-darwin with the patch provided by UTM for a month, but this is not the official solution provided by qemu.~~

QEMU has recently merged a new patch into the mainline.
https://gitlab.com/qemu-project/qemu/-/commit/fd207677a83087454b8afef31651985a1df0d2dd

```
qemu.overrideAttrs (
    _finalAttrs: previousAttrs: {
      patches =
        previousAttrs.patches
        ++ lib.optional stdenv.targetPlatform.isDarwin (
          fetchpatch {
            name = "fix-sme-darwin.patch";
            url = "https://gitlab.com/qemu-project/qemu/-/commit/fd207677a83087454b8afef31651985a1df0d2dd.patch";
            hash = "sha256-VgY2Z+PaHGt7fIEsUPrGbk/TF5bQk5QjvlJAmJb8Eiw=";
          }
        );
    }
  )
```
