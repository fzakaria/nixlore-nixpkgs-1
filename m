From: "jwillikers" <jwillikers@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] perlPackages.NetSNMP: add patch to support modern SHA algorithms for authentication
Date: Thu, 24 Oct 2024 15:32:18 +0000
Message-ID: <349861.c2435619120@nixpkgs.nixlore.dev>
In-Reply-To: <349861@nixpkgs.nixlore.dev>
References: <349861@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/349861#issuecomment-2435619120
X-GitHub-Login: jwillikers
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Okay, I've done a couple of things.

1. I fixed the tests.
2. I applied the patches from Fedora's package. These are probably the same as https://github.com/michal-josef-spacek/Net-SNMP since Michal Josef Špaček submitted those patches to the Fedora package. There's just a couple less patches in Fedora then there are commits in the repo. These patches correct the dependencies defined in the project so that we don't need to add our own patches to reflect this. These patches also have the benefit of adding more tests.
3. I adapted the patch https://github.com/openbsd/ports/blob/master/net/p5-Net-SNMP/patches/patch-lib_Net_SNMP_Security_USM_pm to work on top of the Fedora patches.
4. I included additional tests for each of the new SHA algorithms in the adapted patch.

I've reworked the commits to reflect these changes. Let me know if I should rework or reorder anything. Thanks!
