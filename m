From: "RossSmyth" <RossSmyth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] autoPatchPkgConfigHook: init
Date: Wed, 25 Nov 2026 15:54:58 +0000
Message-ID: <394610.c7167426372@nixpkgs.nixlore.dev>
In-Reply-To: <394610@nixpkgs.nixlore.dev>
References: <394610@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/394610#issuecomment-7167426372
X-GitHub-Login: RossSmyth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As noted in #334195, pkgconf broke this and considers being able to use paths in files a bug they will not fix.

This hook has compatibility with `pkg-config`, which does support absolute paths, but I have not been able to get `pkg-config` to work in all cases. For some reason it fails to find some libraries that pkgconf can. Unfortunately it seems we can either rewrite to absolute paths xor use pkgconf.
