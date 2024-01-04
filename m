From: "oxalica" <oxalica@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Tracking issue: superfluous use of `pname`
Date: Thu, 04 Jan 2024 18:52:55 +0000
Message-ID: <277994.c1877600685@nixpkgs.nixlore.dev>
In-Reply-To: <277994@nixpkgs.nixlore.dev>
References: <277994@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/277994#issuecomment-1877600685
X-GitHub-Login: oxalica
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Ideally the `finalAttrs` should be the standardized, as opposed to `rec`:
> 
> #119942
> 
> It looks for yet another reason to get rid of both `rec` and `pname`.

`rec` and `finalAttrs` are two orthogonal features. Yes, someone is using them incorrectly and should be fixed. But when you try to replace intended non-overriding `rec` with overriding `finalAttrs` (or vice versa), it's introducing a new bug and fix itself in a new way. The issue of mindlessly replacing `rec` with `finalAttrs` is exactly what causing this particular issue, and is observed in the PR your mentioned https://github.com/NixOS/nixpkgs/pull/119942/files#r801044378.

> Nowadays the finalAttrs design pattern was implemented only for stdenv.mkDerivation, but ideally it should be the standard - and then all appearances of `= pname` would become `= finalAttrs.pname`.

Don't introduce another `with`, please.
