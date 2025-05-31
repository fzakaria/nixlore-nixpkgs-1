From: "MatthewCroughan" <MatthewCroughan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] comfyui: init at unstable-2025-04-26
Date: Sat, 31 May 2025 21:18:28 +0000
Message-ID: <402112.c2925749500@nixpkgs.nixlore.dev>
In-Reply-To: <402112@nixpkgs.nixlore.dev>
References: <402112@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/402112#issuecomment-2925749500
X-GitHub-Login: MatthewCroughan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@DieracDelta

> I'm curious how these security concerns can be remedied for the base package in this PR?

It's not something you fix in the package, but in the nixos module, by using DynamicUser and providing capabilities one-by-one like I'm doing in my module, which largely copies from ollama's NixOS Module.

> will adding a new folder to upstream only break future versions

Honestly, comfyui and its ecosystem is so fscked absolutely anything is possible if you don't fool the program and its modules into thinking the pwd is an exact replica of the source code. What my tricks in my flake do is allow the bits that need to be mutable, and disallow the bits that do not need to be mutable, forcing the module user to use nix to define those bits, such as custom nodes an models, etc.
