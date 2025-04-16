From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nix build: `set -xe` leaks outside buildPhase
Date: Wed, 16 Apr 2025 21:07:45 +0000
Message-ID: <399303.c2810797839@nixpkgs.nixlore.dev>
In-Reply-To: <399303@nixpkgs.nixlore.dev>
References: <399303@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/399303#issuecomment-2810797839
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think you could work around the issue by doing your `set -xe` in a sub-shell inside the buildPhase, or by reverting it at the end of your buildPhase. nixpkgs' stdenv uses the same shell session for all build phases on purpose.
