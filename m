From: "bendlas" <bendlas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] nixos/fcgiwrap: refactor to fix permissions
Date: Fri, 05 Jul 2024 13:18:36 +0000
Message-ID: <318599.c2210865825@nixpkgs.nixlore.dev>
In-Reply-To: <318599@nixpkgs.nixlore.dev>
References: <318599@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/318599#issuecomment-2210865825
X-GitHub-Login: bendlas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> * I did not see a way to fix the footgun/LPE introduced by the existing module in a backward compatible way

That's what I don't understand: Are you putting "tightening the socket permissions" on the same level of incompatibility as "changing nixos options in an incompatible way"? If so, is there a way to convince you that those aren't even in the same ballpark of breakage?

Or is there another security enhancement that I'm failing to see?

> * the bundle with the support of multi-instances made sense and something desirable, especially since users are going to need to check/adjust their config for the first bullet point anyway

Most wouldn't, because the only thing accessing the fcgiwrap socket will be nginx in many cases.

Besides that, I do support the multi-instance thing. And I'm still wondering what @mweinelt has against pulling up a new hierarchy and mapping the old one to that.
