From: "Gabriella439" <Gabriella439@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/21] macOS support for NixOS tests
Date: Wed, 21 Feb 2024 23:21:18 +0000
Message-ID: <282401.c1958305894@nixpkgs.nixlore.dev>
In-Reply-To: <282401@nixpkgs.nixlore.dev>
References: <282401@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/282401#issuecomment-1958305894
X-GitHub-Login: Gabriella439
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@roberth: Alright, I think I finally understood what you were proposing and implemented that.  The main caveat is that I had to get rid of the `nixpkgs.pkgs = lib.mkDefault pkgs;` in the `nixosTest` entry point because that breaks this (and some other stuff, too) since defining `nixpkgs.pkgs` (even just as a default) causes all other `nixpkgs.*` options to be ignored.  I don't know if making that change to the `nixosTest` entry point will break other stuff, though.
