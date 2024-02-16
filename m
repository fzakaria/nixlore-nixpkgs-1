From: "abysssol" <abysssol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] ollama: 0.1.17 -> 0.1.24
Date: Fri, 16 Feb 2024 01:11:22 +0000
Message-ID: <289108.c1947589475@nixpkgs.nixlore.dev>
In-Reply-To: <289108@nixpkgs.nixlore.dev>
References: <289108@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/289108#issuecomment-1947589475
X-GitHub-Login: abysssol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Was there a specific reason to not use the already-packaged llama-cpp? It looks like we're doing a bit of extra work here now, but I'm not sure what do we gain that way.

I used the vendored submodule of llama-cpp because:
1. Ollama's custom build script does patching of llama-cpp's source, so I don't think the existing nix package would work.
2. It was simpler than trying to splice together a separate `fetchFromGithub` source and applying necessary patches.
