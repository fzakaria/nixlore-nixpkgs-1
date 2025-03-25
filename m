From: "ConnorBaker" <ConnorBaker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: magma
Date: Tue, 25 Mar 2025 14:34:43 +0000
Message-ID: <393035.c2751476286@nixpkgs.nixlore.dev>
In-Reply-To: <393035@nixpkgs.nixlore.dev>
References: <393035@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/393035#issuecomment-2751476286
X-GitHub-Login: ConnorBaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The NixOS Hydra doesn’t build with CUDA support enabled, so that’s why it doesn’t exist there.

I’ll take a look at this later today to see if I can reproduce.

Any idea if your builds occur in a tmpfs-backed directory or on disk? I have a fuzzy recollection of the default Nix configuration using a build directory on a tmpfs mount (which is limited to half the amount of RAM)… but I’m on my phone so who knows 🤷‍♂️

Also, did you specify any `cudaCapabilities` in your Nixpkgs config? If not, I’d recommend doing so because it makes builds faster and closures smaller.
