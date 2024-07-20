From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] xev{d,e}: Fix darwin build
Date: Sat, 20 Jul 2024 19:35:00 +0000
Message-ID: <328422.rc1685524016@nixpkgs.nixlore.dev>
In-Reply-To: <328422.rc1684346918@nixpkgs.nixlore.dev>
References: <328422@nixpkgs.nixlore.dev> <328422.rc1684346918@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/328422#discussion_r1685524016
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/xe/xevd/0001-xevdm_util-Avoid-skipping-cnt_tmp-values.patch b/pkgs/by-name/xe/xevd/0001-xevdm_util-Avoid-skipping-cnt_tmp-values.patch

Ah, I see, it’s a `-Werror` thing. I think we should generally lean towards disabling `-Werror` in Nixpkgs anyway since it’s really more of a development/upstream CI aid. I’d personally be more comfortable hitting the approve button on `-Wno-error` (perhaps scoped to this specific warning?), just because otherwise it’s a change that will result in us carrying an `xevd` that behaves differently to every other package of it out there.

I don’t know enough about motion estimation to ascertain whether this is a bug or something weirder, and the fact that it’s present in both the encoder and decoder means that even if it is a bug, there might need to be consideration about compatibility with already‐existing encoded streams. Upstream is more qualified to handle that mess than us.
