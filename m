From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] staging-next 2024-04-22
Date: Thu, 02 May 2024 08:57:37 +0000
Message-ID: <306080.c2089942318@nixpkgs.nixlore.dev>
In-Reply-To: <306080@nixpkgs.nixlore.dev>
References: <306080@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/306080#issuecomment-2089942318
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Propagating just `gobject-introspection.setupHook` wouldn't fix `python3Packages.pydbus` build, so let me propagate it whole for now. (feel free to improve)

As mentioned [above](https://github.com/NixOS/nixpkgs/pull/306080#issuecomment-2081520383), you would need both the setup hook and `glib`. `gobject-introspection` itself is not needed.

> To my knowledge you always needed the wrapper for applications for gobject stuff to work.

If you just needed GLib (or other bindings shipped with gobject-introspection), wrapper was not needed since `${gobject-introspection}/lib/girepository-1.0` is implicitly on typelib path. Now that GLib bindings were moved to `glib` package, `${glib}/lib/girepository-1.0` must be added to `GI_TYPELIB_PATH` by the wrapper (or `gobject-introspection` setup hook for build time).
