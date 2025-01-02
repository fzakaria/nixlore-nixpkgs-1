From: "xinyangli" <xinyangli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] matrix-synapse: only include used optional dependencies in check
Date: Thu, 02 Jan 2025 04:07:00 +0000
Message-ID: <369859.c2567267837@nixpkgs.nixlore.dev>
In-Reply-To: <369859@nixpkgs.nixlore.dev>
References: <369859@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/369859#issuecomment-2567267837
X-GitHub-Login: xinyangli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixed according to comments.

But this approach kind of assumes that no one uses `matrix-synapse-unwrapped` separately (I believe so), since if an optional dependency gets marked as broken later, the build might still pass, and a feature that was working perfectly fine in the previous build could just stop working silently in the new build.
