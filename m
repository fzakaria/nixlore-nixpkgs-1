From: "sarahec" <sarahec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] code-cursor: add Darwin support, bump to 0.45.8
Date: Sun, 19 Jan 2025 20:32:33 +0000
Message-ID: <374944.c2601011534@nixpkgs.nixlore.dev>
In-Reply-To: <374944@nixpkgs.nixlore.dev>
References: <374944@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/374944#issuecomment-2601011534
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Patched an issue with the automatic update script -- the Darwin files have spaces in their names. `nix-url-prefetch` didn't seem to check that before, but now it does. Fixed by constructing the package name and passing it: `nix-url-prefetch $url --name "cursor-$version"`
