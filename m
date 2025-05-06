From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libepoxy: propagate buildInputs
Date: Tue, 06 May 2025 20:46:52 +0000
Message-ID: <403479.c2855934357@nixpkgs.nixlore.dev>
In-Reply-To: <403479@nixpkgs.nixlore.dev>
References: <403479@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/403479#issuecomment-2855934357
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
$ rg '#include' $(nix build nixpkgs#libepoxy.dev --print-out-paths --system x86_64-darwin )/include/epoxy
/nix/store/avf0jw5srky3vl3zkwlgb4dj8cikhzyc-libepoxy-1.5.10-dev/include/epoxy/gl.h
35:#include "epoxy/common.h"
89:#include "epoxy/gl_generated.h"

/nix/store/avf0jw5srky3vl3zkwlgb4dj8cikhzyc-libepoxy-1.5.10-dev/include/epoxy/gl_generated.h
21:#include <inttypes.h>
22:#include <stddef.h>
24:#include "epoxy/common.h"
```
~~`libGL` propagation might not even be necessary on darwin. It might even just be a stub anyways. But not sure there, not a darwin expert.~~
