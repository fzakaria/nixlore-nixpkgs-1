From: "turboMaCk" <turboMaCk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] elmPackages.elm: Unpin TLS library, apply patch
Date: Wed, 25 Jun 2025 06:54:26 +0000
Message-ID: <417682.c3003587614@nixpkgs.nixlore.dev>
In-Reply-To: <417682@nixpkgs.nixlore.dev>
References: <417682@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/417682#issuecomment-3003587614
X-GitHub-Login: turboMaCk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@ElvishJerricco I was talking about this with @evancz on elm side of things. Plan is to upgrade nginx package.elm-lang.org is using this weekend so either way this patch could hopefully go away soon.

Attacks I believe are very unfeasible. In short -- what this is doing is that it queries metadata about packages from package.elm-lang.org. The response includes sha hashes of the packages, available versions etc. The source code itself is fetched from github as tarballs and checksums are verified (on a tarball). Version on package.elm-lang.org side must match git tag in github. Then elm unpacks the tarball and does its thing. The tricky bit is that namespace author/package must mirror on both github and elm side - this is also causing problems when someone changes their github handle. So even if someone would succeed in MITM to package.elm-lang.org they don't have a control over the actual tarball.

EDIT: Sorry I think it's actually using zip files, not tarballs.
