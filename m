From: "kilyanni" <kilyanni@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/17] adaptivecpp: init at 24.06.0
Date: Fri, 13 Dec 2024 11:01:45 +0000
Message-ID: <360893.c2541195339@nixpkgs.nixlore.dev>
In-Reply-To: <360893@nixpkgs.nixlore.dev>
References: <360893@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/360893#issuecomment-2541195339
X-GitHub-Login: kilyanni
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@illuhad We're using ROCm 6.0.2 (Nix seems a little out of date here), the arch one is on 6.2.1 & 6.2.4 for some packages. Both are definitely >= ROCm 6 though.

I interpreted the difference in Action as the Arch one doing Linking and stuff in one step, whereas on the Nix one splits it out into several, linking in a later step.
What's odd as well is the `--rocm-path` being passed on Arch but not on Nix, maybe this is because of that difference in order as well?

@yboettcher Can you make any sense of the ofBorg failures? It looks like it's just the test failing, however:
- It's failing to *build*, not to run
- The error seems to be that it fails to resolve python, but python is an explicit build input for the tests. It might need to be a nativeBuildInput?
- I cannot reproduce the failure locally, despite sandboxing being on. I don't know what other differences should be possible even?

We could just comment them out to get this merged sooner though I think, seeing as they don't run as they should anyways and it's working for Nvidia already.
