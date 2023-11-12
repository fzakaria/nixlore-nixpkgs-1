From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stdenv: Test the perf impact of inheriting from lib
Date: Sun, 12 Nov 2023 18:32:21 +0000
Message-ID: <266886.rc1390459977@nixpkgs.nixlore.dev>
In-Reply-To: <266886.rc1390310473@nixpkgs.nixlore.dev>
References: <266886@nixpkgs.nixlore.dev> <266886.rc1390310473@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/266886#discussion_r1390459977
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/stdenv/generic/make-derivation.nix b/pkgs/stdenv/generic/make-derivation.nix
> @@ -3,6 +3,42 @@
>  stdenv:
>  
>  let
> +  inherit (lib)

Indeed it does not. (and please just call it C++ Nix or whatever, even if that's still unnecessarily reductive in my opinion)

I suppose it behaves like a source transformation that goes from
```
with e1; e2
```
to
```
let inherit (e1) <free variables of e2>;
in e2
```
You could even generalize that for nested `with` using some `//`. I suppose tvix does not implement that because multiple `with` is even more frowned upon than a single `with`?

If you have more info, I'd be interested.
