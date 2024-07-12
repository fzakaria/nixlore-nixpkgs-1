From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Prevent some rebuilds for future Nix reformats
Date: Fri, 12 Jul 2024 17:15:52 +0000
Message-ID: <326430.c2225997170@nixpkgs.nixlore.dev>
In-Reply-To: <326430@nixpkgs.nixlore.dev>
References: <326430@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/326430#issuecomment-2225997170
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The `cabalSdist` test can be made to not depend on the formatting of the *generated* Nix file by using `haskell.lib.compose.overrideSrc` at the call site to use a filtered source. If this filtered source is also passed correctly to the other derivation that uses it (near the call site of `generated.nix`), all should be fine.

See #320572, #321246.
