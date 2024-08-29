From: "Sodivad" <Sodivad@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qt6packages.qtwayland: Update wayland.xml to version 1.23.0
Date: Thu, 29 Aug 2024 07:12:51 +0000
Message-ID: <337913.c2316875156@nixpkgs.nixlore.dev>
In-Reply-To: <337913@nixpkgs.nixlore.dev>
References: <337913@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/337913#issuecomment-2316875156
X-GitHub-Login: Sodivad
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It looks like the following upstream issue:
The problem is QtWaylandCompositor uses `wayland-scanner` with the `public-code` option.  This causes `wl_interface` definitions to be exported. `libwayland` also exports a set of protocol definitions of the core protocol.
In this case qtwaylandcompositor has `wl_shm_interface`  corresponding to version 1, libwayland has `wl_shm_interface`  corresponding to version 2. The dynamic linker resolves the symbol to the one from qtwaylandcompositor. Now  `wl_display_init_shm` will call `wl_global_create` with version 2. This fails because the version is higher than the interface version. In effect *no* `wl_shm` global will be present. 
This is something most clients cannot cope with.
