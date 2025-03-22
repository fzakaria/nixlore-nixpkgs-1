From: "Moraxyc" <Moraxyc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: darwin.linux-builder: Does not start on macOS 15.2
Date: Sat, 22 Mar 2025 16:30:16 +0000
Message-ID: <375907.c2745345010@nixpkgs.nixlore.dev>
In-Reply-To: <375907@nixpkgs.nixlore.dev>
References: <375907@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/375907#issuecomment-2745345010
X-GitHub-Login: Moraxyc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@krad246 Yes, that's one approach. I use an overlay to handle this, like this:

```nix
nixpkgs.overlays = [
          (_final: _prev: {
            qemu = _prev.qemu.overrideAttrs (
              _finalAttrs: previousAttrs: {
                patches =
                  previousAttrs.patches
                  ++ _prev.lib.optional _prev.stdenv.targetPlatform.isDarwin (
                    _prev.fetchpatch {
                      name = "fix-sme-darwin.patch";
                      url = "https://gitlab.com/qemu-project/qemu/-/commit/fd207677a83087454b8afef31651985a1df0d2dd.patch";
                      hash = "sha256-VgY2Z+PaHGt7fIEsUPrGbk/TF5bQk5QjvlJAmJb8Eiw=";
                    }
                  );
              }
            );
          })
];
```
