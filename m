From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fontconfig: 2.16.2 -> 2.17.1
Date: Sat, 06 Sep 2025 19:47:56 +0000
Message-ID: <422662.r3193855132@nixpkgs.nixlore.dev>
In-Reply-To: <422662@nixpkgs.nixlore.dev>
References: <422662@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/422662#pullrequestreview-3193855132
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Looking at the changes:

- Removes the legacy `~/.fonts.conf`. Use `$XDG_CONGIG_DIR/fontconfig/fonts.conf`.
- Adds `conf.d/48-guessfamily.conf` template. We could add an option but that can be done when someone wants it, the fonconfig module probably needs a redo anyway.
- configure flag for default bitmap config linking: https://gitlab.freedesktop.org/fontconfig/fontconfig/-/commit/15cf5fb89701fd662231bc541e84696559fd26e0. We link it ourselves in the NixOS module anyway.

Builds fine, new pango version requires this and builds fine with it as well.

Reviewed-by: jtojnar <jtojnar@users.noreply.github.com>
