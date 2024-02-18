From: "mschwaig" <mschwaig@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] ollama: 0.1.17 -> 0.1.24
Date: Sun, 18 Feb 2024 19:46:32 +0000
Message-ID: <289108.c1951426948@nixpkgs.nixlore.dev>
In-Reply-To: <289108@nixpkgs.nixlore.dev>
References: <289108@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/289108#issuecomment-1951426948
X-GitHub-Login: mschwaig
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Regarding ollama, what I remember reading about how they added ROCm support, they build both a CUDA and a ROCm version of llama.cpp, and link to those two binaries in different ways (also renaming some symbols for that purpose), and then at runtime call into both of them to find the working one.

IMO we would not need any of that logic in nixpkgs. I'm assuming we would want to just give hem the one llama.cpp version we want them to run with. That should make more sense for us in almost any case.

I have not actually read up on all of this again to verify this info, but the PR that originally implemented ROCm support and how they build llama.cpp now should be this one: https://github.com/ollama/ollama/pull/1146

Since llama.cpp recently got a number of different backends I would imagine that approach might become an issue for them as well.
