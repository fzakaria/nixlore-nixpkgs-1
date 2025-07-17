From: "emmanuelrosa" <emmanuelrosa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sparrow: add arch64-linux support
Date: Thu, 17 Jul 2025 17:25:51 +0000
Message-ID: <422060.c3084863338@nixpkgs.nixlore.dev>
In-Reply-To: <422060@nixpkgs.nixlore.dev>
References: <422060@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/422060#issuecomment-3084863338
X-GitHub-Login: emmanuelrosa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In regards to testing, I first enabled aarch64-linux emulation since I'm on x86-64-linux: `binfmt.emulatedSystems = [ "aarch64-linux" ];`

Then, I built the aarch64-linux version of the package, which I believe was something like: `nix build .#legacyPackages.aarch64-linux.sparrow`

Next, I checked the ELF header of the java executable referenced by the package to ensure that it was aarch64-linux, using `file`.

Finally, I executed the launch script, which due to the aarch64-linux emulation, ran on my x86-64 system. I used `htop` to confirm qemu was running the executable, but it was pretty obvious that I wasn't running the x86-64 binary due to how much slower it was.
