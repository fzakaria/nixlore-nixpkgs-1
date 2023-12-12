From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] HaskellPackages.PortMidi: fix ALSA plugins load path
Date: Tue, 12 Dec 2023 12:26:54 +0000
Message-ID: <273757.c1851940293@nixpkgs.nixlore.dev>
In-Reply-To: <273757@nixpkgs.nixlore.dev>
References: <273757@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/273757#issuecomment-1851940293
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This mechanism is kind of unusual and not too useful, since it only works for `ghcWithPackages`.

My suggestion would be to patch `PortMidi`, so that it falls back to a hardcoded `alsa-plugins`-based path if `ALSA_PLUGINS_PATH`. This has the additional benefit that the user can still override the variable to whatever they like.
