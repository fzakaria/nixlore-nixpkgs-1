From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/stub-ld: init module
Date: Tue, 14 Jan 2025 09:12:30 +0000
Message-ID: <269551.c2589388065@nixpkgs.nixlore.dev>
In-Reply-To: <269551@nixpkgs.nixlore.dev>
References: <269551@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/269551#issuecomment-2589388065
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Honestly I'm not too happy about adding such a huge *build*-time closure by default in order to just improve a FHS error message.

I believe we should at least remove it from all NixOS tests.  Right now they require bootstrapping several different stdenvs, and I think that simply disabling stub-ld will drop one of them (32-bit musl stdenv).  This is especially annoying when you bisect a NixOS test regression that happened on staging.  (or I guess anytime when you build a NixOS and don't have binaries from someone already)
