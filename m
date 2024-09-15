From: "nicoonoclaste" <nicoonoclaste@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Tracking: deprecate sha256 attribute in fetchers in favor of hash = "<SRI hash>"
Date: Sun, 15 Sep 2024 14:14:39 +0000
Message-ID: <325892.c2351612047@nixpkgs.nixlore.dev>
In-Reply-To: <325892@nixpkgs.nixlore.dev>
References: <325892@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/325892#issuecomment-2351612047
X-GitHub-Login: nicoonoclaste
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> There are many fetchers that are based on others(`fetchFromOrCz` is based on `fetchzip`, `fetchFrom9Front` is based on either `fetchurl` or `fetchgit`, etc). Will the sha256 attribute have to be deprecated in those fetchers first, or in the underlying ones?

I wrote some normalization helpers in #342072 which convert `{ hash, sha256, sha512, ... }` into `{ outputHash, outputHashAlgo }`.  In that approach, the underlying fetchers (`fetchurl`, `fetchgit`, etc.) need to be updated first.

PS: To be clear, the prefered way for callers to specify the hash would still be the `hash` attribute, in SRI format; `{ outputHash, outputHashAlgo }` is only used internally to represent the potentially-legacy arguments in a uniform way.
