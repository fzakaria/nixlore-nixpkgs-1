From: "l0b0" <l0b0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Feature request: Deprecation detection mechanism for NixOS module options
Date: Sat, 26 Jul 2025 09:52:26 +0000
Message-ID: <416984.c3121576306@nixpkgs.nixlore.dev>
In-Reply-To: <416984@nixpkgs.nixlore.dev>
References: <416984@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/416984#issuecomment-3121576306
X-GitHub-Login: l0b0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The [workaround](https://gitlab.com/engmark/root/-/merge_requests/960/diffs) turned out to be obvious:

1. Join the stable and unstable configurations into a single `if`/`else` rather than putting them in their respective old/new places.
2. Check for the _unstable_ property instead of the stable and deprecated property, so that the deprecated property is never evaluated on unstable systems.
