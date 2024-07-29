From: "kkoniuszy" <kkoniuszy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: bitwig-studio: vulkan fails to create a GPU accelerated window surface (Solution: Don't use AMDVLK)
Date: Mon, 29 Jul 2024 07:06:00 +0000
Message-ID: <330577.c2255100480@nixpkgs.nixlore.dev>
In-Reply-To: <330577@nixpkgs.nixlore.dev>
References: <330577@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/330577#issuecomment-2255100480
X-GitHub-Login: kkoniuszy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hm, do you need the entire amdvlk package for LLMs? I think you can just install the AMD ROCm libraries, they should work fine with RADV. 

Anyway, I guess the cleanest way would be using devshells for your AI-related projects. You can make a `flake.nix` that provides a shell with whatever packages you need and just run `nix develop` to enter it (or automate that with `direnv`). This way you wouldn't clutter your system with packages that could potentially cause issues such as amdvlk. Devshells are also convenient because you can use them to apply some workarounds – for example, you could set some environment variable to force amdvlk or whatever.
