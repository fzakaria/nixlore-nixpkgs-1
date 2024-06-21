From: "keenanweaver" <keenanweaver@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] obs-vkcapture: install 32bit wrapper
Date: Fri, 21 Jun 2024 13:27:11 +0000
Message-ID: <321493.c2182754360@nixpkgs.nixlore.dev>
In-Reply-To: <321493@nixpkgs.nixlore.dev>
References: <321493@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/321493#issuecomment-2182754360
X-GitHub-Login: keenanweaver
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Do you know if this would also assist with flatpak OpenGL capturing? Here's an example: 

Does not capture (OpenGL game flatpak, using nix package)
```
┌───────────────────>
│keenan in ~ 3s
❄️ zsh ›
└─>obs-gamecapture io.openrct2.OpenRCT2
ERROR: ld.so: object '/nix/store/hrymyxiizlvpny7kqjhmasaqk9ni68f4-obs-vkcapture-1.5.0/$LIB/obs_glcapture/libobs_glcapture.so' from LD_PRELOAD cannot be preloaded (cannot open shared object file): ignored.
ERROR: ld.so: object '/nix/store/hrymyxiizlvpny7kqjhmasaqk9ni68f4-obs-vkcapture-1.5.0/$LIB/obs_glcapture/libobs_glcapture.so' from LD_PRELOAD cannot be preloaded (cannot open shared object file): ignored.
ERROR: ld.so: object '/nix/store/hrymyxiizlvpny7kqjhmasaqk9ni68f4-obs-vkcapture-1.5.0/$LIB/obs_glcapture/libobs_glcapture.so' from LD_PRELOAD cannot be preloaded (cannot open shared object file): ignored.
ERROR: ld.so: object '/nix/store/hrymyxiizlvpny7kqjhmasaqk9ni68f4-obs-vkcapture-1.5.0/$LIB/obs_glcapture/libobs_glcapture.so' from LD_PRELOAD cannot be preloaded (cannot open shared object file): ignored.
ERROR: ld.so: object '/nix/store/hrymyxiizlvpny7kqjhmasaqk9ni68f4-obs-vkcapture-1.5.0/$LIB/obs_glcapture/libobs_glcapture.so' from LD_PRELOAD cannot be preloaded (cannot open shared object file): ignored.
ERROR: ld.so: object '/nix/store/hrymyxiizlvpny7kqjhmasaqk9ni68f4-obs-vkcapture-1.5.0/$LIB/obs_glcapture/libobs_glcapture.so' from LD_PRELOAD cannot be preloaded (cannot open shared object file): ignored.
ERROR: ld.so: object '/nix/store/hrymyxiizlvpny7kqjhmasaqk9ni68f4-obs-vkcapture-1.5.0/$LIB/obs_glcapture/libobs_glcapture.so' from LD_PRELOAD cannot be preloaded (cannot open shared object file): ignored.
ERROR: ld.so: object '/nix/store/hrymyxiizlvpny7kqjhmasaqk9ni68f4-obs-vkcapture-1.5.0/$LIB/obs_glcapture/libobs_glcapture.so' from LD_PRELOAD cannot be preloaded (cannot open shared object file): ignored.
ERROR: ld.so: object '/nix/store/hrymyxiizlvpny7kqjhmasaqk9ni68f4-obs-vkcapture-1.5.0/$LIB/obs_glcapture/libobs_glcapture.so' from LD_PRELOAD cannot be preloaded (cannot open shared object file): ignored.
ERROR: ld.so: object '/nix/store/hrymyxiizlvpny7kqjhmasaqk9ni68f4-obs-vkcapture-1.5.0/$LIB/obs_glcapture/libobs_glcapture.so' from LD_PRELOAD cannot be preloaded (cannot open shared object file): ignored.
ERROR: ld.so: object '/nix/store/hrymyxiizlvpny7kqjhmasaqk9ni68f4-obs-vkcapture-1.5.0/$LIB/obs_glcapture/libobs_glcapture.so' from LD_PRELOAD cannot be preloaded (cannot open shared object file): ignored.
ERROR: ld.so: object '/nix/store/hrymyxiizlvpny7kqjhmasaqk9ni68f4-obs-vkcapture-1.5.0/$LIB/obs_glcapture/libobs_glcapture.so' from LD_PRELOAD cannot be preloaded (cannot open shared object file): ignored.
ERROR: ld.so: object '/nix/store/hrymyxiizlvpny7kqjhmasaqk9ni68f4-obs-vkcapture-1.5.0/$LIB/obs_glcapture/libobs_glcapture.so' from LD_PRELOAD cannot be preloaded (cannot open shared object file): ignored.
```

Does capture (OpenGL game flatpak, using the flatpak obs-vkcapture)
```
┌───────────────────>
│keenan in ~
❄️ zsh ›
└─>flatpak run --command=/usr/lib/extensions/vulkan/OBSVkCapture/bin/obs-gamecapture io.openrct2.OpenRCT2 openrct2
```

Does capture (Vulkan game flatpak, using nix package)
```
┌───────────────────>
│keenan in ~
❄️ zsh ›
└─>obs-gamecapture net.pcsx2.PCSX2
ERROR: ld.so: object '/nix/store/hrymyxiizlvpny7kqjhmasaqk9ni68f4-obs-vkcapture-1.5.0/$LIB/obs_glcapture/libobs_glcapture.so' from LD_PRELOAD cannot be preloaded (cannot open shared object file): ignored.
```
