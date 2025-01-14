From: "igo95862" <igo95862@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] bubblejail: init at 0.9.4.1
Date: Tue, 14 Jan 2025 19:57:47 +0000
Message-ID: <373790.c2590989147@nixpkgs.nixlore.dev>
In-Reply-To: <373790@nixpkgs.nixlore.dev>
References: <373790@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/373790#issuecomment-2590989147
X-GitHub-Login: igo95862
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Note that `meson install` _is not_ being called, seemingly some other install method is happening.

This is probably what is causing this issue. Does Nix always skip install step when installing?

> I will try to use a plain `stdenv.mkDerivation` call instead of `makePythonApplication`.

This could help. bubblejail is not a traditional Python application and is much closer to a regular meson project like systemd or mesa.
