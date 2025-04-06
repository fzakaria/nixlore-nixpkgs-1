From: "BirdeeHub" <BirdeeHub@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] neovimUtils.wrapNeovimUnstable: support vim.o.exrc
Date: Sun, 06 Apr 2025 09:21:07 +0000
Message-ID: <395991.c2781326088@nixpkgs.nixlore.dev>
In-Reply-To: <395991@nixpkgs.nixlore.dev>
References: <395991@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/395991#issuecomment-2781326088
X-GitHub-Login: BirdeeHub
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

pros to --set

more secure because it cant be set from the command line

can still be overridden inside the wrapper with --set VIMINIT wrapper argument

cons to --set

cant be set from the command line

---

pros to --set-default

can be overridden from the command line by setting VIMINIT

Can still be made to be unsettable by setting VIMINIT yourself in a later wrapper argument, although it will need to find some way to get the path of the config.

cons to --set-default

Overriding from the command line is not very useful because you cant easily use it to run some config and then call the normal config, because the wrapper doesnt tell you the path of the config.

can be overridden from the command line, and that could possibly be considered less safe
