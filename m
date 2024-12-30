From: "outfoxxed" <outfoxxed@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: breakpad: src/common/module.cc:194:52: error: 'find_if' is not a member of 'std'
Date: Mon, 30 Dec 2024 05:46:27 +0000
Message-ID: <368994.c2565049412@nixpkgs.nixlore.dev>
In-Reply-To: <368994@nixpkgs.nixlore.dev>
References: <368994@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/368994#issuecomment-2565049412
X-GitHub-Login: outfoxxed
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Seems to have been caused by a stdenv version change. `prev.breakpad.override { stdenv = pkgs.gcc13Stdenv; };` builds fine.
