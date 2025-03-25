From: "arunoruto" <arunoruto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] copilot-language-server: fix dynamically linked error in copilot-language-server derivation
Date: Tue, 25 Mar 2025 10:34:02 +0000
Message-ID: <391748.c2750810801@nixpkgs.nixlore.dev>
In-Reply-To: <391748@nixpkgs.nixlore.dev>
References: <391748@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/391748#issuecomment-2750810801
X-GitHub-Login: arunoruto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Thanks ! I don't have the solution to your question, but have you checked how similar packages are made in `nixpkgs` ?

Editors have sometimes a normal version and a `-fhs` version. Both are available. But I haven't seen such a situation with LSPs...
I guess having both versions would be fine with a small hint in the description to use the FHS version if dependency errors happen.

I am starting to believe, that the problem is related to the users nixpkgs version. Folks on stable releases don't have that problem and those using unstable face the issue... Not sure what change unstable introduced that created this problem... 
But if this issue is consistent with 25.05, we can just drop the non FHS version and make the FHS version the default one.
