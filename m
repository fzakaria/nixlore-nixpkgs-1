From: "rhelmot" <rhelmot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stdenv: Enable `separateDebugInfo` for all ELF platforms
Date: Sat, 29 Jun 2024 16:09:06 +0000
Message-ID: <323405.c2198247088@nixpkgs.nixlore.dev>
In-Reply-To: <323405@nixpkgs.nixlore.dev>
References: <323405@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/323405#issuecomment-2198247088
X-GitHub-Login: rhelmot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oh yes, I'm familiar with the option, my concern was that the separation is already taking place on the FreeBSD derivations and I believe the mechanism for this is actually the FreeBSD build system instead of the hook, so I'm worried that those will get overridden by this option. I can't test it now, but my next steps would be to check if FreeBSD mkDerivation secretly sets the separateDebugInfo flag, and if not, can we somehow disable the build system's stripping and have it done through the standard nixpkgs mechanism.
