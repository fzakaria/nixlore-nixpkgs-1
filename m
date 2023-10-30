From: "Yarny0" <Yarny0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixosTests.xfce: Check if any coredumps are found
Date: Mon, 30 Oct 2023 11:16:15 +0000
Message-ID: <264260.c1784972842@nixpkgs.nixlore.dev>
In-Reply-To: <264260@nixpkgs.nixlore.dev>
References: <264260@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/264260#issuecomment-1784972842
X-GitHub-Login: Yarny0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just a thought:

I'm not sure if it gets too much of an effort to grep for all possible core dumps.  On the other hand, I guess in most vm tests in NixOS, a coredump is a bad sign and should make the test fail, irrespective of the particular process that dumped core.

Maybe we should by default (but disable-able via a switch for each test) alter systemd-coredump to crash the machine in every vm test, so we can catch all coredumps without the need to list them one by one.
