From: "prusnak" <prusnak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ollama: Ollama always rebuilds
Date: Mon, 26 May 2025 08:36:09 +0000
Message-ID: <411055.c2908966988@nixpkgs.nixlore.dev>
In-Reply-To: <411055@nixpkgs.nixlore.dev>
References: <411055@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/411055#issuecomment-2908966988
X-GitHub-Login: prusnak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You are building CUDA version of ollama. Cuda is non-free so it is not built on hydra.nixos.org which populates the default cache.nixos.org

If you do not want to rebuild from source everytime, you need to add the community cache which also builds non-free stuff.

See https://nix-community.org/cache/ and https://app.cachix.org/cache/nix-community for more info.
