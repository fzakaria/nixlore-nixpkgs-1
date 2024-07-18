From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] python3Packages.langchain-openai: init at 0.1.17
Date: Thu, 18 Jul 2024 17:46:47 +0000
Message-ID: <328207.c2237157678@nixpkgs.nixlore.dev>
In-Reply-To: <328207@nixpkgs.nixlore.dev>
References: <328207@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/328207#issuecomment-2237157678
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

>     1. Review the files where you updated the hashes and make sure you also updated the checkout refs. (They should only be `langchain-core==` for the langchain-core file. Otherwise, use the name of the thing you're building.)

I think this is what I did and fixed.

>     2. You're going to run into `ModuleNotFound` on [langchain-standard-tests](https://github.com/langchain-ai/langchain/tree/master/libs/standard-tests). I'm currently banging my head on that -- do we add `libs/standard-tests` to the module search path? Do we build it as a subpackage (but not put into the nix cache)?

I fixed that too in a `preConfigure` hook.
