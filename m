From: "OlivierLDff" <OlivierLDff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] gstreamer: 1.26.0 -> 1.26.3
Date: Fri, 27 Jun 2025 22:18:38 +0000
Message-ID: <420649@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/420649
X-GitHub-Login: OlivierLDff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On the way of a bug tracking after updating to 25.05 (gstreamer 1.24.10 -> 1.26.0), I updated gstreamer with the hope it would fix my issue, but an vain. Anyway I thought sharing the work could be interesting and save someone else the time.

This PR mostly update tags and shas. I also removed patch that I think got merged. Anyway they were causing conflict upon merging.

In case anyone wonder, here is also an overlay I used to port this PR in my flake:

```nix
(final: prev: {
  gst_all_1 = prev.gst_all_1 // {
    gstreamer = prev.gst_all_1.gstreamer.overrideAttrs (oldAttrs: rec {
      version = "1.26.3";
      src = final.fetchurl {
        url = "https://gstreamer.freedesktop.org/src/gstreamer/gstreamer-${version}.tar.xz";
        hash = "sha256-3GYWAyISk9zMdAhiQl61T7vtYPsp0IyAHUQKaj/4JoA=";
      };
    });
    gst-plugins-base =
      (prev.gst_all_1.gst-plugins-base.override {
        gstreamer = final.gst_all_1.gstreamer;
      }).overrideAttrs
        (oldAttrs: rec {
          version = "1.26.3";
          src = final.fetchurl {
            url = "https://gstreamer.freedesktop.org/src/gst-plugins-base/gst-plugins-base-${version}.tar.xz";
            hash = "sha256-Tvn57wkCUwjOIg4t0iqJ5MmS2MpxuWjjxwrwY07CeTM=";
          };
        });
    gst-plugins-good =
      (prev.gst_all_1.gst-plugins-good.override {
        gst-plugins-base = final.gst_all_1.gst-plugins-base;
      }).overrideAttrs
        (oldAttrs: rec {
          version = "1.26.3";
          src = final.fetchurl {
            url = "https://gstreamer.freedesktop.org/src/gst-plugins-good/gst-plugins-good-${version}.tar.xz";
            hash = "sha256-/k7JZw7f5rseXycWmuFFtawt0hismL2CUcj7pBrTPFM=";
          };
          # only keep the first patch in the list
          patches = [
            (builtins.elemAt oldAttrs.patches 0)
          ];
        });
    gst-plugins-bad =
      (prev.gst_all_1.gst-plugins-bad.override {
        gstreamer = final.gst_all_1.gstreamer;
        gst-plugins-base = final.gst_all_1.gst-plugins-base;
      }).overrideAttrs
        (oldAttrs: rec {
          version = "1.26.3";
          src = final.fetchurl {
            url = "https://gstreamer.freedesktop.org/src/gst-plugins-bad/gst-plugins-bad-${version}.tar.xz";
            hash = "sha256-lcSNrK8UJ29OWV9MvKlLPP6/wiKF52XiqlbQpydddWE=";
          };
          # only keep the first patch in the list
          patches = [
            (builtins.elemAt oldAttrs.patches 0)
          ];
        });
    gst-plugins-ugly =
      (prev.gst_all_1.gst-plugins-ugly.override {
        gst-plugins-base = final.gst_all_1.gst-plugins-base;
      }).overrideAttrs
        (oldAttrs: rec {
          version = "1.26.3";
          src = final.fetchurl {
            url = "https://gstreamer.freedesktop.org/src/gst-plugins-ugly/gst-plugins-ugly-${version}.tar.xz";
            hash = "sha256-QX9e6JX3NKwDQbNxnBdf/xa0yOrogG4p4XCzvLPZ26U=";
          };
        });
    gst-plugins-rs = (
      prev.gst_all_1.gst-plugins-rs.override {
        gstreamer = final.gst_all_1.gstreamer;
        gst-plugins-base = final.gst_all_1.gst-plugins-base;
        gst-plugins-good = final.gst_all_1.gst-plugins-good;
        gst-plugins-bad = final.gst_all_1.gst-plugins-bad;
      }
    );
  };
})
```


Also a side note unrelated if someone end up here looking for the same bug as me: https://github.com/standard-ai/tracing-gstreamer/issues/25

---
GitHub: https://github.com/NixOS/nixpkgs/pull/420649
base-commit: 6cfd122daeaf7ea118e15f00678a3cc5b440cb11
