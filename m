From: "abysssol" <abysssol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] ollama: 0.1.17 -> 0.1.24
Date: Mon, 19 Feb 2024 02:45:38 +0000
Message-ID: <289108.c1951600633@nixpkgs.nixlore.dev>
In-Reply-To: <289108@nixpkgs.nixlore.dev>
References: <289108@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/289108#issuecomment-1951600633
X-GitHub-Login: abysssol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@mschwaig Thank you, I think I understand what you are suggesting, at least at a high level. Though since I don't know that much about ollama's implementation, I currently don't have a good idea of what would need to change to get it working right. I'll probably have to start reading ollama's source and get a decent understanding of how it actually works, and what it actually requires from llama.cpp, which could potentially take weeks.

My current thought is that it would be good to get this pull request merged soon, so it can get to nixpkgs-unstable quickly and actually be usable/useful (it's working correctly now as far as I can tell). After that, and maybe backporting to latest stable (what do you think?), I could try to implement your described changes to ollama's build system in a separate pull request.

I feel like the longest we should wait before merging this would be until ollama's next release, which fixes [an issue](https://github.com/ollama/ollama/issues/2502) where 0.1.25 won't find/use amd gpus on nix due to a missing driver file, `/sys/module/amdgpu/version`.
It is probably worth waiting for 0.1.26, though, because 0.1.24 introduced a performance problem where loading a model with `ollama run <model>` will take far longer than it should, 10 to 60+ seconds, before you can start prompting.

Any thoughts?

Oh also, `ofborg` has been `pending` for a day or two now, does anyone know why it's not finishing it's tests, and how to get it to do so?
