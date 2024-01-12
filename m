From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nginx: fix build with musl libc
Date: Fri, 12 Jan 2024 22:42:14 +0000
Message-ID: <263147.c1890077165@nixpkgs.nixlore.dev>
In-Reply-To: <263147@nixpkgs.nixlore.dev>
References: <263147@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/263147#issuecomment-1890077165
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > NACK, I think we ought to keep the `-Werror`.
> 
> Why though? Werror is a flag meant for developers and keeping it, will continue to add churn like this one. Usually you are focused on removing churn.

If developers intend us to use the software with `-Werror`, we should probably keep doing that and block any upgrade that goes against this, I'm not NGINX upstream and would prefer to special-case any requirement to remove a warning rather than assume that we should remove all warnings by default.

I don't see the relation with the churn? It's a matter of support, we should spend time sending patches upstream to improve the compatibility of NGINX with musl and those flags will disappear.
