From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Revert "lib.meta.availableOn: Return false if pkg parameter is null"
Date: Sat, 24 May 2025 08:10:51 +0000
Message-ID: <410179.c2906615794@nixpkgs.nixlore.dev>
In-Reply-To: <410179@nixpkgs.nixlore.dev>
References: <410179@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/410179#issuecomment-2906615794
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> fooSupport being true when libfoo is null (i.e. not available)

The problem is, your assumptions don't hold. In the case of `libGL`, it is null on Darwin. Not because it is unsupported. No, it is part of the stdenv, and very much supported. Unless you also change how darwin stubs work (*yet again*), you can't go assuming null means unsupported.

Arguably we'd want two nulls, an "inclusive null" and an "exclusive null", that we can tell apart here. But that seems unrealistic. Your presented use case might even be valid. But currently, it just doesn't mesh well with the rest of nixpkgs design.
