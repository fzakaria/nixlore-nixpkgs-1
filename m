From: "raboof" <raboof@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Standardize on specific JDK Versions
Date: Mon, 27 May 2024 13:44:38 +0000
Message-ID: <313211.c2133518491@nixpkgs.nixlore.dev>
In-Reply-To: <313211@nixpkgs.nixlore.dev>
References: <313211@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/313211#issuecomment-2133518491
X-GitHub-Login: raboof
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> * Add a `jdk21` top-level package alongside the   existing `jdk` alias, which would continue to point to the latest LTS version.

(seems this was already done in #258507)

> * Disallow references to `jdk` within other derivations. Instead, require explicit references to specific versions like `jdk17` or `jdk21`. This approach prevents package breakage when the `jdk`  alias is updated to a newer LTS version.

The disadvantage of this is that, once we update `jdk` beyond `jdk21`, for packages that have `jdk21` as an input we can't distinguish between 'this package is on jdk21 because it doesn't work with the default jdk' and 'this package is on jdk21 because nobody bothered to update it'.

TBH, I think we should encourage referring to `jdk`, and if updating `jdk` breaks packages that's those packages maintainers' responsibility. If they're broken and somebody notices, we've found a new maintainer. If they're broken and nobody notices, perhaps we should drop those packages anyway.

> Prioritize LTS versions: When possible, encourage referencing LTS versions. For example, if a program works with both `jdk17` and `jdk18`, prefer jdk17 due to its LTS status.

Why? I think I'd prefer having a little breakage each non-LTS upgrade over having a lot of breakage each LTS upgrade.
