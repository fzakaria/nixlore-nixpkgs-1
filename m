From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/postgresql: fails to run in nixos-unstable (25.11.20250704.5c724ed)
Date: Sun, 06 Jul 2025 10:44:09 +0000
Message-ID: <422835.c3041305516@nixpkgs.nixlore.dev>
In-Reply-To: <422835@nixpkgs.nixlore.dev>
References: <422835@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/422835#issuecomment-3041305516
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah, there is *very* likely a custom post-start script involved. My bet is that it uses `$PSQL`, but this variable is not set anymore. We switched to providing `psql` on `PATH` and caling it as `psql`. It's good that this fails, though, because the current post-start script needs to be adjusted after #403645 anyway.
