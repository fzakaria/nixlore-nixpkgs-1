From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] stdenv: add no-broken-symlinks hook
Date: Sun, 09 Feb 2025 14:50:21 +0000
Message-ID: <370750.c2646339387@nixpkgs.nixlore.dev>
In-Reply-To: <370750@nixpkgs.nixlore.dev>
References: <370750@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/370750#issuecomment-2646339387
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I'd suggest to
> [...] 
>     2. Extend the hook to add option(s) to delete the erronous paths, via some filter/glob/list/bool.

The hook could also export a bash function to remove given paths, iff they are problematic symlinks. That way we'd get build time check for when the invariant is broken, unlike `rm $out/...`.
