From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_Update_request:_gupnp-igd_1.2.0_=E2=86=92_1.6.0_(or_provide?= =?utf-8?q?_separated_package),_and_make_libnice_use_it?=
Date: Sun, 05 Jan 2025 23:50:46 +0000
Message-ID: <371265.c2571794971@nixpkgs.nixlore.dev>
In-Reply-To: <371265@nixpkgs.nixlore.dev>
References: <371265@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/371265#issuecomment-2571794971
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> However from a research it seems like updating this package is not simple, as commit [e11af6c](https://github.com/NixOS/nixpkgs/commit/e11af6c7563f9cb8b892d16d86e1474dd186c6c4) ("gupnp-igd: freeze updates") says that "1.6.0 has a different API version".

It does not make sense to update the package as, from the point of dependents, it is basically a different library – projects do not depend on `gupnp` but rather either on `gupnp-1.2`, or on `gupnp-1.6` (names of the pkg-config files).

So, splitting hairs, what you would be doing is removing the old package and putting a new one in its place.

---

There is some more context in #360897.

Telepathy is pretty much dead so I would not block on it. The only remaining clients in Nixpkgs is Polari, which only uses `telepathy-idle` and `telepathy-glib` and some desktop integration in KDE and Lomiri. So it should be safe to remove `telepathy-gabble` and most of the other ecosystem at will.

There are [no real changes](https://gitlab.gnome.org/GNOME/gupnp-igd/-/compare/1.2.0...1.6.0) to gupnp-igd other than the libsoup ABI bump so it should be fine to patch consumers to use the newer version as long as they do not pull in `gupnp` 1.2 or `libsoup_2_4`.

We should also remove `gupnp` 1.2 API libraries from Nixpkgs. They have not been maintained upstream for a while now.
