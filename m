From: "tpwrules" <tpwrules@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] m1n1: init at 1.4.21
Date: Thu, 17 Jul 2025 23:51:08 +0000
Message-ID: <420888.c3085885576@nixpkgs.nixlore.dev>
In-Reply-To: <420888@nixpkgs.nixlore.dev>
References: <420888@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/420888#issuecomment-3085885576
X-GitHub-Login: tpwrules
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If you are waiting for my explicit approval, I will try to do some testing this weekend. Please don’t feel it’s necessary though.

Regarding my earlier comment, the point is that  some NixOS code will always be needed to glue the boot components together and stick them in the right place, and that code is unlikely to live in Nixpkgs proper. Without that code, having m1n1 and u-boot available doesn’t mean much. Using the Asahi kernel is also mostly possible without that code.

For what it’s worth, back near the beginning of the Asahi project I did a patch to u-boot so that the device trees did not need to be intermingled with m1n1 and could instead be loaded by u-boot using standard mechanisms, but the Asahi folks were quite uninterested. This would have made using an arbitrary kernel without managing the boot components easier. Maybe their opinion has changed in the intervening years but I’m not sure off the top of my head where the patch ran off to.

This PR does of course move us closer to the right NixOS code being useful in a default case which isn’t a bad thing.
