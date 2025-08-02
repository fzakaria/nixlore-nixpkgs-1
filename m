From: "nta" <nta@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Microsoft Edge fails to sync settings for work account
Date: Sat, 02 Aug 2025 10:17:22 +0000
Message-ID: <343401.c3146416913@nixpkgs.nixlore.dev>
In-Reply-To: <343401@nixpkgs.nixlore.dev>
References: <343401@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/343401#issuecomment-3146416913
X-GitHub-Login: nta
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It seems that `libmip_core.so` started depending on `libxml.so.2` _anyway_, which is also replaced by a newer ABI version as of two months ago, and a [workaround](https://github.com/NixOS/nixpkgs/blob/bd210dd16af288350175f92bbadc4a29f213ac83/pkgs/applications/networking/remote/citrix-workspace/generic.nix#L93C1-L104C6) like in `citrix-workspace` would entail adding a `knownVulnerabilities` entry that'd chain down to main Edge, even if this is only used for AAD support, at least until upstream cuts a new 2.13 release that has [the fix](https://gitlab.gnome.org/GNOME/libxml2/-/commit/17d950ae33c23f87692aa179bacedb6743f3188a).

Hiding this behind a toggle for AAD support _could_ work but would still be nasty - and perhaps a unified approach for libxml2 "legacy" for binary packages like some other distros do would be... useful.

For the time being, here's my overlay once again:

```nix
      microsoft-edge = prev.microsoft-edge.overrideAttrs (old: (
        let
          deps = [
            (final.libxml2.overrideAttrs rec {
              version = "2.13.8";
              src = final.fetchurl {
                url = "mirror://gnome/sources/libxml2/${lib.versions.majorMinor version}/libxml2-${version}.tar.xz";
                hash = "sha256-J3KUyzMRmrcbK8gfL0Rem8lDW4k60VuyzSsOhZoO6Eo=";
              };
            })
          ];
        in {
          rpath = old.rpath + ":" + lib.makeLibraryPath deps + ":" + lib.makeSearchPathOutput "lib" "lib64" deps;
          binpath = old.binpath + ":" + lib.makeBinPath deps;
        }
      ));
```
