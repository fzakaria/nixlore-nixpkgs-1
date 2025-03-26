From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vimPlugins: rename nvimSkipModule into nvimSkipModules
Date: Wed, 26 Mar 2025 23:48:56 +0000
Message-ID: <393379.c2756015353@nixpkgs.nixlore.dev>
In-Reply-To: <393379@nixpkgs.nixlore.dev>
References: <393379@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/393379#issuecomment-2756015353
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

it's more convoluted than I expected to do this nix side. I couldn't have the eval see nvimSkipModule.
I tried to rewrite buildVimPlugin with lib.extendMkDerivation to access the fixed point to no avail. I think it is something worth doing but in a separate PR.

I could go full nuke and `exit 1` in the if but let's assume the build goes on: 
case1: build works. Ok so nvimSkipModule was not needed
case2: build fails: person looks at the logs and sees the message. We are still ok.
