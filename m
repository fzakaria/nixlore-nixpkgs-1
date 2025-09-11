From: "bkabrda" <bkabrda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: docker: Missing forward rules for custom bridge network
Date: Thu, 11 Sep 2025 13:50:17 +0000
Message-ID: <417641.c3280834393@nixpkgs.nixlore.dev>
In-Reply-To: <417641@nixpkgs.nixlore.dev>
References: <417641@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/417641#issuecomment-3280834393
X-GitHub-Login: bkabrda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi folks 👋 I've just hit this issue today. After a lot of debugging/searching, the problem seems to be that there is a bug in iptables 1.8.11 that prevents Docker from correctly adding the FORWARD rules. It's discussed [here](https://github.com/moby/moby/issues/48844) and the [fix is already available in iptables git](https://git.netfilter.org/iptables/commit/?id=40406dbfaefbc204134452b2747bae4f6a122848), although not yet released.

Debian/Ubuntu fixed this by adding the patch downstream to their iptables package. Maybe we could do the same?

Edit: the reason this worked in 24.11 is that it shipped iptables 1.8.10, which didn't have this regression.
