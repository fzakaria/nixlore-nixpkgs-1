From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Tracking issue: superfluous use of `pname`
Date: Thu, 04 Jan 2024 18:31:04 +0000
Message-ID: <277994.c1877572760@nixpkgs.nixlore.dev>
In-Reply-To: <277994@nixpkgs.nixlore.dev>
References: <277994@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/277994#issuecomment-1877572760
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> They definitely should be fixed.

Ideally the `finalAttrs` should be the standardized, as opposed to `rec`:

https://github.com/NixOS/nixpkgs/pull/119942

Nowadays the finalAttrs design pattern was implemented only for stdenv.mkDerivation, but ideally it should be the standard - and then all appearances of `= pname` would become `= finalAttrs.pname`.

It looks for yet another reason to get rid of both `rec` and `pname`.
