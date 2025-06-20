From: "jrbp" <jrbp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: yabridge failing to build during initial mesonConfigurePhase
Date: Fri, 20 Jun 2025 22:02:41 +0000
Message-ID: <417905.c2993018955@nixpkgs.nixlore.dev>
In-Reply-To: <417905@nixpkgs.nixlore.dev>
References: <417905@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/417905#issuecomment-2993018955
X-GitHub-Login: jrbp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Seems to be due to [this issue](https://github.com/robbert-vdh/yabridge/issues/431) which has been fixed upstream.

Using the a more recent commit (upstream did not put out a new tagged release)
```nix
    src = pkgs.fetchFromGitHub {
      owner = "robbert-vdh";
      repo = "yabridge";
      rev = "918d24a16e8eda9ac2eac692704770dfed96f6ee";
      hash = "sha256-pxQ+B4WF9iWNeLholSSqSMLJ3lz/Ub/PfgkAuacUAqc=";
    };
```
and updating the [meson.build portion of the patch file](https://github.com/NixOS/nixpkgs/blob/0acc2fefb80be812447e77d33def802e4e41073b/pkgs/tools/audio/yabridge/hardcode-dependencies.patch#L1C1-L13C80) to
```
diff --git a/meson.build b/meson.build
index 12ecb974..a6e39ff6 100644
--- a/meson.build
+++ b/meson.build
@@ -218,7 +218,7 @@ if is_64bit_system
   xcb_64bit_dep = dependency('xcb')
 endif
 if with_bitbridge
-  xcb_32bit_dep = winegcc.find_library('xcb')
+  xcb_32bit_dep = winegcc.find_library('xcb', dirs: ['@libxcb32@/lib'])
 endif
 
 # These are all headers-only libraries, and thus won't require separate 32-bit
```
I was able to get it to build.
