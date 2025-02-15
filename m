From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] libpq: init at 17.2
Date: Sat, 15 Feb 2025 18:05:08 +0000
Message-ID: <359659.c2661028035@nixpkgs.nixlore.dev>
In-Reply-To: <359659@nixpkgs.nixlore.dev>
References: <359659@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/359659#issuecomment-2661028035
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ah, the problem is that the use of `pkg-config` is gated behind a cargo feature (because it uses the `pkg_config` crate) which is terrible for us since the user controls that via Cargo.lock, not us (i.e. I don't think we can force features on via crate overrides).
