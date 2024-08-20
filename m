From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Firefox crashes on wayland with NVIDIA due egl-wayland update and related sync issue
Date: Tue, 20 Aug 2024 00:27:32 +0000
Message-ID: <335791.c2297744199@nixpkgs.nixlore.dev>
In-Reply-To: <335791@nixpkgs.nixlore.dev>
References: <335791@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/335791#issuecomment-2297744199
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
firefox-unwrapped> In file included from Unified_cpp_webrender_bindings0.cpp:29:
firefox-unwrapped> /build/firefox-129.0.1/gfx/webrender_bindings/RenderCompositorEGL.cpp:162:13: error: use of undeclared identifier 'MozContainerSurfaceLock'
firefox-unwrapped>   162 |   UniquePtr<MozContainerSurfaceLock> lock;
firefox-unwrapped>       |             ^
firefox-unwrapped> /build/firefox-129.0.1/gfx/webrender_bindings/RenderCompositorEGL.cpp:164:23: error: no member named 'LockSurface' in 'mozilla::widget::GtkCompositorWidget'
firefox-unwrapped>   164 |     lock = gtkWidget->LockSurface();
firefox-unwrapped>       |            ~~~~~~~~~  ^
```
```nix
(fetchpatch {
  name = "nvidia-egl-wayland-compat.patch";
  url = "https://hg.mozilla.org/mozilla-central/raw-rev/eb230ecdf8eb";
  hash = "sha256-IaLltxf5W1WEzxvbi10wphqXVQPtBiLc2zlk38CIiz4=";
})
```
The patch does not apply on any of the source builds we have. Will have to recheck tomorrow.
