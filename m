From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] lib/systems: move kernel configuration out of the platform structure
Date: Wed, 02 Jul 2025 15:39:13 +0000
Message-ID: <419895.c3028339630@nixpkgs.nixlore.dev>
In-Reply-To: <419895@nixpkgs.nixlore.dev>
References: <419895@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/419895#issuecomment-3028339630
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It introduces arguments that I hope will go away very soon (`target` and `preferBuiltin`, e.g.) but that out‐of‐tree users would immediately have to adapt to. It could also lead to silently broken boots in edge cases (e.g. custom integration of ARMv5 boot) where split outputs would produce a proper error from a file no longer existing. YMMV on whether it’s better to just merge this and then do more breaking changes interface in a week or two or just wait, but cleaning this up to avoid introducing interfaces that I hope to be unnecessary soon is next on my stack after I get `preferBuiltin = false;` working on my BPI‐R4.
