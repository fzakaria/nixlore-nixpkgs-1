From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] ardour_8, connman_dmenu, das_watchdog, lsp-plugins and 5 more: enable strictDeps and structuredAttrs
Date: Fri, 11 Dec 2026 19:58:23 +0000
Message-ID: <600695.c7632851115@nixpkgs.nixlore.dev>
In-Reply-To: <600695@nixpkgs.nixlore.dev>
References: <600695@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600695#issuecomment-7632851115
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Each extra change is something the package needs once strictDeps is on: only `nativeBuildInputs` are on the build PATH, and `patchShebangs` only looks at host inputs.

- moospace, tambura: `faust2jaqt` and `faust2lv2` run during the build.
- surge: `rsync` runs during the install.
- ardour_8: `msgfmt` runs during the build, and `bashNonInteractive` keeps `ardour8-lua` and the scripts in `lib/ardour8` patched.
- connman_dmenu: `bashNonInteractive` keeps its shebang patched.
- das_watchdog: the `xmessage` path is now passed directly instead of being looked up with `which`.
- lsp-plugins (structuredAttrs): `make $makeFlags config` passed only the first flag, so it now uses `concatTo`.

The outputs match the current build.
