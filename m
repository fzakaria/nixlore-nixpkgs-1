From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vlc-bittorrent: init at 2.15.0
Date: Wed, 20 Mar 2024 13:20:17 +0000
Message-ID: <296950.c2009551496@nixpkgs.nixlore.dev>
In-Reply-To: <296950@nixpkgs.nixlore.dev>
References: <296950@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/296950#issuecomment-2009551496
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Not entirely sure what that does. Would it be better if it was enabled in this package?

As @ambroisie pointed out before, each of `*buildInputs` has a specific purpose. The `nativeBI` ones run on the host  machine, the `BI`s run on the target machine.

Let's make a mental experiment.
Think on a cross-compilation environment: you have an Intel machine that you will use for creating an Android app for a cellphone.

Things like the `autoconf` scripts should be present on the Intel machine. This is roughy a nativeBI
Things like the SDL library that the Android app expects in order to show a fancy triangle on the screen of the cellphone should be present on the cellphone. This is roughly a BI.

When you do not set  `strictDeps`, it will default to `false`, and then Nixpkgs will not try to isolate those concerns, treating everything as a BI.

When you set strictDeps to true, Nixpkgs will split those concerns. Sometimes it reveals bugs on the expression or in the upstream code, then it is always a good idea to set it as true.

You can ask why strictDeps is not set as true by default. The reasons are historic - cross-compilation is hard to abstract well and not all upstream softwares were projected to deal with it nicely.
