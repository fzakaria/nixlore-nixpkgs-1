From: "tomfitzhenry" <tomfitzhenry@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/shadow: introduce security.shadow.enable
Date: Thu, 16 May 2024 13:52:36 +0000
Message-ID: <312187.c2115315281@nixpkgs.nixlore.dev>
In-Reply-To: <312187@nixpkgs.nixlore.dev>
References: <312187@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/312187#issuecomment-2115315281
X-GitHub-Login: tomfitzhenry
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> enable=false -> greetd.enable = true

SGTM. I looked into doing that. I'm familiar with `assertions`, but the difficulty is making sure that the assertion runs, even if `config.security.shadow.enable` is false.

I looked for examples in `nixpkgs` of how to do this, and found an example relating to `programs.screen.enable` ( https://github.com/NixOS/nixpkgs/blob/bf446f08bff6814b569265bef8374cfdd3d8f0e0/nixos/modules/programs/screen.nix#L26-L33 ) but the example assertion entirely fails to run! I've raised an issue for screen's broken assert: https://github.com/NixOS/nixpkgs/issues/312194

I've found a fix for that module, which I've raised in https://github.com/NixOS/nixpkgs/pull/312210 , but it's a bit gross...

I'll wait for that question to be resolved before continuing on this PR.
