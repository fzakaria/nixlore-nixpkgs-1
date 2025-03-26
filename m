From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] Modular services
Date: Wed, 26 Mar 2025 09:47:44 +0000
Message-ID: <372170.c2753790407@nixpkgs.nixlore.dev>
In-Reply-To: <372170@nixpkgs.nixlore.dev>
References: <372170@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/372170#issuecomment-2753790407
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I tried modularizing an existing service and found a case where I needed the value of `config.security.wrapperDir`. The simple solution was to add a `securityWrapperDir` option to the interface of my module and explicity pass it through, but do we have a better way of doing? Are the specifics of adding `fusermount3` to my `PATH` an artifact of using NixOS and not within the scope of the portable module?

https://github.com/NixOS/nixpkgs/pull/393345/commits/07383b42a38a0c916b6aaf6a6dfce80dcadff0a7
