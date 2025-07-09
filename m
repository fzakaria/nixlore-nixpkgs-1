From: "sxmair" <sxmair@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] jib-cli: init at 0.13.0
Date: Wed, 09 Jul 2025 09:59:56 +0000
Message-ID: <421200.c3051968939@nixpkgs.nixlore.dev>
In-Reply-To: <421200@nixpkgs.nixlore.dev>
References: <421200@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/421200#issuecomment-3051968939
X-GitHub-Login: sxmair
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Updates made from previous comments:

What was the issue?
- The jib-cli package was building fine but not runnable due to improper wrapping.

Changes made to fix the issues:
- Changed from `makeWrapper` to custom wrapper (`$out/bin/jib`) that:
  - Uses `${jre}/bin/java`  to run the CLI JAR.
  - Sets the classpath correctly.
  - Passes through all CLI arguments.

- Verified that after this change:
  - `./result/bin/jib --version` reports `0.13.0`.
  - `./result/bin/jib --help` and `build` commands work as expected (not hanging anymore).
