From: "TomaSajt" <TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rustPlatform.{fetchCargoVendor,importCargoLock}: fix dereferencing logic
Date: Sun, 16 Mar 2025 01:20:36 +0000
Message-ID: <390171.c2727110151@nixpkgs.nixlore.dev>
In-Reply-To: <390171@nixpkgs.nixlore.dev>
References: <390171@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/390171#issuecomment-2727110151
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Okay, I managed to fix `importCargoLock` as well... it was as simple as doing `cp -prvL ... || true` aka. ignoring the non-zero exit code. This works because only after everything that can be copied has been copied do we get the error.
