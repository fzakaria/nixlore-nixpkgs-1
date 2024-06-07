From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] private-gpt: init at 0.5.0
Date: Fri, 07 Jun 2024 23:52:49 +0000
Message-ID: <305586.c2155704035@nixpkgs.nixlore.dev>
In-Reply-To: <305586@nixpkgs.nixlore.dev>
References: <305586@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/305586#issuecomment-2155704035
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
❯ nix-shell -I nixpkgs=flake:github:NixOS/nixpkgs/master '<nixpkgs>' -p 'python3.withPackages (ps: [ ps.private-gpt ])'
...
❯ python
Python 3.11.9 (main, Apr  2 2024, 08:25:04) [GCC 13.2.0] on linux
Type "help", "copyright", "credits" or "license" for more information.
>>> import llama_index.embeddings.ollama            
>>> llama_index.embeddings.ollama.OllamaEmbedding
<class 'llama_index.embeddings.ollama.base.OllamaEmbedding'>
>>>
```
There's no problem with "imports", `dependencies`, or `propagatedBuildInputs` in the environment with just `private-gpt` and its closure (which includes the something-or-other-openai from the git-blamed commit)
