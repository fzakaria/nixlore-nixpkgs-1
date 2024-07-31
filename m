From: "tie" <tie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stdenv: fix unbound NIX_LOG_FD in `nix develop`
Date: Wed, 31 Jul 2024 07:24:34 +0000
Message-ID: <330830.c2259849174@nixpkgs.nixlore.dev>
In-Reply-To: <330830@nixpkgs.nixlore.dev>
References: <330830@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/330830#issuecomment-2259849174
X-GitHub-Login: tie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

>Is it a side-effect of https://github.com/NixOS/nix/issues/8987 by chance?

@trofi, yes, these functions were recorded in a separate derivation where `NIX_LOG_FD` was set. I’m OK with this Nix behavior, but we should probably document that stdenv’s setup.sh and hooks shouldn’t have significant side effects when _sourced_ (and use phases instead e.g. when creating files).
