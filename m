From: "tejing1" <tejing1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/stub-ld: init module
Date: Mon, 05 Feb 2024 07:44:27 +0000
Message-ID: <269551.c1926392739@nixpkgs.nixlore.dev>
In-Reply-To: <269551@nixpkgs.nixlore.dev>
References: <269551@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/269551#issuecomment-1926392739
X-GitHub-Login: tejing1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ugh. I'm not sure it's feasible to make that option such that the module cleans up after itself when the option is changed.

How about this:
- Add a pair of options to control the path of `ld.so` used, which default to `/${libDir}/${ldsoBasename}` we're currently using.
- Make those options nullable, and if they are null, produce no tmpfiles rule at all.
- Make those options hidden, as they should be very rarely used and have the annoying caveat that altering them leaves mess behind, which we can also note in the description.
