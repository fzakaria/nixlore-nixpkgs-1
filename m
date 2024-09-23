From: "das-g" <das-g@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] postgresqlPackages: replace custom installPhase with buildPostgresqlExtension helper
Date: Mon, 23 Sep 2024 19:49:54 +0000
Message-ID: <344039.c2369232331@nixpkgs.nixlore.dev>
In-Reply-To: <344039@nixpkgs.nixlore.dev>
References: <344039@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/344039#issuecomment-2369232331
X-GitHub-Login: das-g
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> One way to solve both of this would me to create a wrapper around `mkDerivation` specifically for postgresql extensions - and then prepend the `postInstall` hook code to the derivation-provided `postInstall` code. This would always run first, making `postInstall` work normally again. This wrapper would have to be used explicitly - and all postgresql extensions would do so. Other packages would not be affected.

That sounds like the right way to me.
