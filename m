From: "abysssol" <abysssol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ollama: Add needed rocm libraries to rocmPath
Date: Mon, 08 Apr 2024 00:54:08 +0000
Message-ID: <297447.c2041682252@nixpkgs.nixlore.dev>
In-Reply-To: <297447@nixpkgs.nixlore.dev>
References: <297447@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/297447#issuecomment-2041682252
X-GitHub-Login: abysssol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@dchambers I'm not sure if I'm missing some important context or something, but shouldn't the nixos service be the most convenient way to use ollama?
``` nix
services.ollama = {
  enable = true;
  acceleration = "rocm";
  # optional: if using stable nixos, you can override the stable, outdated version with the unstable version
  package = unstable.ollama;
};
```
