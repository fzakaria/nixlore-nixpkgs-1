From: "CyberShadow" <CyberShadow@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] jreleaser-cli: init at 1.13.1
Date: Sun, 07 Apr 2024 05:38:21 +0000
Message-ID: <301914.c2041321001@nixpkgs.nixlore.dev>
In-Reply-To: <301914@nixpkgs.nixlore.dev>
References: <301914@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/301914#issuecomment-2041321001
X-GitHub-Login: CyberShadow
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> but as it downloads about every single JDK vendor you can think of and more during its build

Providing them to it using Nix / nixpkgs sounds like would fix the resource problem. It's not possible to download things inside a Nix build derivation, anyway.

> The author also said it needs some slightly peculiar versions of gradle

I can't help but feel a little suspicious about that...

There's this discussion happening right now:

https://discourse.nixos.org/t/reconsider-reusing-upstream-tarballs/42524

I may be overly paranoid following recent events, but judging from its description, a tool like `jreleaser` looks like the perfect place to plant a backdoor, which in turn backdoors the releases it creates.

> If it is a blocker I could spend some time, I am just not convinced it is a good idea.

I'm new here and not in a position to block anything, but one option on the table is to take it upstream, and kindly ask them to clean up their build, or otherwise their software will not be getting packaged.
