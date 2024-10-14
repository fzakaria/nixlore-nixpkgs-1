From: "georgyo" <georgyo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] glibc: fix locale fallback on non-nixos systems
Date: Mon, 14 Oct 2024 12:33:39 +0000
Message-ID: <347965.c2411105391@nixpkgs.nixlore.dev>
In-Reply-To: <347965@nixpkgs.nixlore.dev>
References: <347965@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/347965#issuecomment-2411105391
X-GitHub-Login: georgyo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The format of the locale archive changing is a legitimate concern, when those happen the _only_ solution is different environment variables, which is what Nixpkgs does. IE, it adds a new environment variable with higher precedents.

Even in those somewhat rare format changes, falling back to the system one on non-nixos systems is about the same as falling back to the one we bundle with glibc.

For the glibc 2.27 format change, when glibc attempted to read the old format it would error silently and pretend it didn't find the file at all.
