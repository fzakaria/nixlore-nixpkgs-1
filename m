From: "timon-schelling" <timon-schelling@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/18] nushellPlugins.*: refactor, add checks, mark some as broken
Date: Wed, 02 Jul 2025 12:44:27 +0000
Message-ID: <420675.c3027738630@nixpkgs.nixlore.dev>
In-Reply-To: <420675@nixpkgs.nixlore.dev>
References: <420675@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/420675#issuecomment-3027738630
X-GitHub-Login: timon-schelling
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

While rebasing https://github.com/NixOS/nixpkgs/pull/420202 and https://github.com/NixOS/nixpkgs/pull/420876 I noticed that the check version test fails for plugins with version `{version}-unstable-{date}` and other similar cases.

Sure, patching the version in Cargo.toml is an option.
```sh
substituteInPlace Cargo.toml \
      --replace-fail 'version = "${lib.head (lib.splitString "-" finalAttrs.version)}"' 'version = "${finalAttrs.version}"'
```

But I don't like patching only to pass that check.

It feels like this pr introduced a "policy" to `nushellPlugins` that disallows plugins where the version that is defined in the code and the way we name that version in nixpkgs are different.

This will lead to problems when trying to update plugins after a nushell-protocol update.
Some plugins bump nushell-protocol without incrementing the version.
See https://github.com/yybit/nu_plugin_compress/commits/main/
And I think we should not interfere with that decision.
This is a case where `{version}-unstable-{date}` should be used, in my opinion.

I suggest using a version test that allows this.
