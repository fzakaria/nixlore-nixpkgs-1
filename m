From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_00/11]_darwin.libcxx:_(=E2=95=AF=C2=B0=E2=96=A1?= =?utf-8?q?=C2=B0=EF=BC=89=E2=95=AF=EF=B8=B5_=E2=94=BB=E2=94=81=E2=94=BB?=
Date: Sat, 31 May 2025 00:31:43 +0000
Message-ID: <398727.c2923810315@nixpkgs.nixlore.dev>
In-Reply-To: <398727@nixpkgs.nixlore.dev>
References: <398727@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/398727#issuecomment-2923810315
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> It might be easier to review if we split up the “using Nix‐built `libc++` with system `libc++abi`” and “using system `libc++`” changes? Especially since AIUI the former will go unused in Nixpkgs at present if we do the latter.

Move everything prior to the introduction of `darwin.libcxx` to a separate PR?

The only issue I can see with that is the dependency between those changes and this one. If those go first, I need to include the stdenv changes to prevent builds from breaking. If this goes first, the stdenv changes in that PR aren’t needed.
