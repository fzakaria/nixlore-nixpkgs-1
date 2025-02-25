From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixForLinking: init
Date: Tue, 25 Feb 2025 23:06:47 +0000
Message-ID: <384099.c2683491650@nixpkgs.nixlore.dev>
In-Reply-To: <384099@nixpkgs.nixlore.dev>
References: <384099@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/384099#issuecomment-2683491650
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Plugins should be solved with `nix.withPlugins` or similar. A `nixForLinking` is not good enough because if anyone changes their Nix to be something else (for sake of argument, imagine *NixOS* setting), chaos will still reign. The choice of the libraries that the executable and plugins share must be as "bound as late" as possible.

However, when linking is not involved, version synchronicity is not necessary. If there are daemon protocol breakages, this is the fault of the Nix developers, not the fault of Nix users for trying out what is supposed to be a supported combination.
