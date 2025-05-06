From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libepoxy: propagate buildInputs
Date: Tue, 06 May 2025 20:26:50 +0000
Message-ID: <403479.r2819555576@nixpkgs.nixlore.dev>
In-Reply-To: <403479@nixpkgs.nixlore.dev>
References: <403479@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/403479#pullrequestreview-2819555576
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Command for checking: `rg '#include' $(nix build nixpkgs#libepoxy.dev --print-out-paths)/include/epoxy`
```
$ rg '#include' result-dev/include/epoxy
result-dev/include/epoxy/gl.h
35:#include "epoxy/common.h"
89:#include "epoxy/gl_generated.h"

result-dev/include/epoxy/egl_generated.h
6:#include <inttypes.h>
7:#include <stddef.h>
9:#include "epoxy/common.h"
10:#include "epoxy/gl.h"
11:#include "EGL/eglplatform.h"

result-dev/include/epoxy/glx.h
35:#include <epoxy/gl.h>
36:#include <X11/Xlib.h>
37:#include <X11/Xutil.h>
49:#include "epoxy/glx_generated.h"

result-dev/include/epoxy/egl.h
35:#include "epoxy/common.h"
46:#include "epoxy/egl_generated.h"

result-dev/include/epoxy/glx_generated.h
21:#include <inttypes.h>
22:#include <stddef.h>
24:#include "epoxy/common.h"
25:#include "epoxy/gl.h"
26:#include <X11/Xlib.h>
27:#include <X11/Xutil.h>

result-dev/include/epoxy/gl_generated.h
21:#include <inttypes.h>
22:#include <stddef.h>
24:#include "epoxy/common.h"
```
Looking at this, both `libGL` (for `EGL` includes) and `libX11` (for X11 includes) seems to be required.
(no, `libGL` does not propagate `libX11`)
