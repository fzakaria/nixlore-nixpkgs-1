From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: colord hardcodes FHS paths
Date: Sat, 27 Jan 2024 21:25:27 +0000
Message-ID: <284338@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/284338
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Apparently, colord hardcodes color profile path to `/usr/share/color/icc`:

https://github.com/hughsie/colord/blob/778877df31c546b02e749aa818240122199313b7/lib/colord/cd-icc-store.c#L595

This makes it impossible to add system-wide custom color profiles declaratively.

Ideally, we would work with upstream to add support for `XDG_DATA_DIRS`.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/284338
