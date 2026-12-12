From: "Split7fire" <Split7fire@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: linuxPackages.vmware: package does not generate the .ko.cer files needed for NixOS 26.11+
Date: Sat, 12 Dec 2026 08:26:53 +0000
Message-ID: <599366.c7648214760@nixpkgs.nixlore.dev>
In-Reply-To: <599366@nixpkgs.nixlore.dev>
References: <599366@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/599366#issuecomment-7648214760
X-GitHub-Login: Split7fire
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Okay, 10 minutes with Google AI and I found a workaround:

```nix
nixpkgs.overlays = [
    (final: prev: {
      linuxKernel = prev.linuxKernel // {
        packagesFor =
          kernel:
          (prev.linuxKernel.packagesFor kernel).extend (
            kfinal: kprev: {
              vmware = kprev.vmware.overrideAttrs (old: {
                postInstall = (old.postInstall or "") + ''
                  find "$out/lib/modules" -type f \( -name "*.ko" -o -name "*.ko.xz" -o -name "*.ko.zst" \) | while read -r mod; do
                    base="''${mod%.xz}"
                    base="''${base%.zst}"
                    touch "$base.cer"
                  done
                '';
              });
            }
          );
      };
    })
  ];
```

Tested on 26.11 — VMware launches and runs fine. It'll do for now while we wait for a proper fix from the maintainers.
