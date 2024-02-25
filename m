From: "abysssol" <abysssol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Ollama: not detecting GPU libraries
Date: Sun, 25 Feb 2024 02:58:33 +0000
Message-ID: <291217.c1962795599@nixpkgs.nixlore.dev>
In-Reply-To: <291217@nixpkgs.nixlore.dev>
References: <291217@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/291217#issuecomment-1962795599
X-GitHub-Login: abysssol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This appears to be happening because the ollama service currently only ever builds the ollama package in cpu mode. If my understanding is correct, then #290363 should fix this, though gpu support won't be enabled automatically.

Once #290363 is merged, rocm would be enabled like this, and should work without any other configuration:
``` nix
services.ollama.enable = true;
services.ollama.acceleration = "rocm";
```
