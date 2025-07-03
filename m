From: "rawkode" <rawkode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: _1password-gui-beta: adopt Wayland
Date: Thu, 03 Jul 2025 12:10:14 +0000
Message-ID: <422068@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/422068
X-GitHub-Login: rawkode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Since 8.11-25.BETA, 1password on Wayland now supports COPY!

https://github.com/NixOS/nixpkgs/blob/55c8c35e5077fab914e14dcb53f895a894927045/pkgs/by-name/_1/_1password-gui/linux.nix#L150

Hopefully we can now start the conversation about disabling this.

If anyone wants to try this themselves, you can start 1password with:

`1password --ozone-platform=wayland` and either add an overlay:

```nix
{ ... }:
final: prev: {
  _1password-gui-beta = prev._1password-gui.overrideAttrs (oldAttrs: rec {
    version = "8.11.0-25.BETA";
    src =
      if prev.stdenv.isDarwin then
        if prev.stdenv.hostPlatform.system == "x86_64-darwin" then
          prev.fetchurl {
            url = "https://downloads.1password.com/mac/1Password-8.11.0-25.BETA-x86_64.zip";
            hash = "sha256-9cE31VdYoxFnxsO0jOLQsXA2SEBUdy7ABvUIfsGEE04=";
          }
        else
          prev.fetchurl {
            url = "https://downloads.1password.com/mac/1Password-8.11.0-25.BETA-aarch64.zip";
            hash = "sha256-eV6gTKbTWkC1Kg5vyGf4tgiBxOQ5ZOKha03PSTGVE9Q=";
          }
      else if prev.stdenv.hostPlatform.system == "x86_64-linux" then
        prev.fetchurl {
          url = "https://downloads.1password.com/linux/tar/beta/x86_64/1password-8.11.0-25.BETA.x64.tar.gz";
          hash = "sha256-TMVquYVZPxJGxn7vEwhSsD5eebM+9xovdBB/5/y2ygc=";
        }
      else
        prev.fetchurl {
          url = "https://downloads.1password.com/linux/tar/beta/aarch64/1password-8.11.0-25.BETA.arm64.tar.gz";
          hash = "sha256-fRgTfZjQRrPbYUKIub+y9iYSBvsElN90ag0maPKTM2g=";
        };
  });
}

```

or wait for #422067

---
GitHub: https://github.com/NixOS/nixpkgs/issues/422068
