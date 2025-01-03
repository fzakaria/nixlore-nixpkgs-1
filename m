From: "TomaSajt" <TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] fetchFromGitHub: use passthru instead of // to expose rev and friends; fetchgit: support adding extra passthru values
Date: Fri, 03 Jan 2025 02:13:29 +0000
Message-ID: <370432.c2568612655@nixpkgs.nixlore.dev>
In-Reply-To: <370432@nixpkgs.nixlore.dev>
References: <370432@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/370432#issuecomment-2568612655
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Also note that even if this fixes calling `overrideAttrs` on derivation, you still won't be able to utilize the fixed point `finalAttrs` feature, since it doesn't use it internally. You would only be able to change values non-reactively.

---
*Sidenote: I really wish the main attrset of `stdenv.mkDerivation` acted like passthru by default (a.k.a. not evaluated and not passed to the builder as shell variables), as it would make supporting fixed point `overrideAttrs` stuff much easier, (and maybe even be able to replace `.override`)*
