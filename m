From: "reedriley" <reedriley@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] gpt4all: 2.8.0 -> 3.2.1
Date: Wed, 28 Aug 2024 19:26:06 +0000
Message-ID: <337747.c2316095265@nixpkgs.nixlore.dev>
In-Reply-To: <337747@nixpkgs.nixlore.dev>
References: <337747@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/337747#issuecomment-2316095265
X-GitHub-Login: reedriley
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

When I apply this patch and build on x86_64-linux, I end up with a file named `60c2zplz1cxvsy27xg7sr5nxirqpkmlr-nomic-embed-text-v1.5.f16.gguf` (with a prepended Nix store hash) in `$out/resources/` - which the resulting binary won't look for.

More specifically - no embeddings for local docs are being generated; and the console has the following error:
```
[Warning] (Wed Aug 28 12:39:01 2024): embllm WARNING: Local embedding model not found
[Warning] (Wed Aug 28 12:39:01 2024): WARNING: Could not load model for embeddings
```
