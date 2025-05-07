From: "eljamm" <eljamm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hyperblobs: init at 2.8.0
Date: Wed, 07 May 2025 16:11:43 +0000
Message-ID: <404422.c2859185427@nixpkgs.nixlore.dev>
In-Reply-To: <404422@nixpkgs.nixlore.dev>
References: <404422@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/404422#issuecomment-2859185427
X-GitHub-Login: eljamm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > How will users use it? If it's only accessible through API calls, it shouldn't be packaged.
> 
> Perhaps it would be more appropriate to package this [as a node package](https://github.com/NixOS/nixpkgs/blob/master/doc/languages-frameworks/javascript.section.md#adding-and-updating-javascript-packages-in-nixpkgs-javascript-adding-or-updating-packages) then, since it's a node library.

I checked [the documentation](https://github.com/NixOS/nixpkgs/blob/master/doc/languages-frameworks/javascript.section.md#javascript-packages-inside-nixpkgs-javascript-packages-nixpkgs), again, and apparently:

> As a rule of thumb, the package set should **only provide end user software packages**, such as command-line utilities. Libraries should only be added to the package set if there is a non-npm package that requires it.

So I guess adding this to `nodePackages` isn't really viable.

> I chose pkgs/by-name/h/hyperblobs following the current [nixpkgs packaging conventions](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#category-hierarchy), which recommend placing new packages under pkgs/by-name/, including Node.js libraries

I wanted to see if there was any better place for this, but I think the best place is indeed `pkgs/by-name`
