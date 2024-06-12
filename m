From: "abysssol" <abysssol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ollama: add overridden versions of ollama to `all-packages.nix`
Date: Wed, 12 Jun 2024 14:06:42 +0000
Message-ID: <319205.c2163103573@nixpkgs.nixlore.dev>
In-Reply-To: <319205@nixpkgs.nixlore.dev>
References: <319205@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/319205#issuecomment-2163103573
X-GitHub-Login: abysssol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've been unable to figure out why the `ollama-{rocm,cuda}` packages are being built in an environment that isn't `stdenv.isLinux`, despite setting `meta.platforms` to only support linux, and I even tested setting `meta.broken`, but nothing worked. So, I ended up just removing the warning.

Do you know if `stdenv.isLinux` can't be trusted sometimes? Does it ever "lie" about the current platform? Otherwise, I can't figure out why these packages would be built on an unsupported platform.

I'm actually a little confused as to how `nix build -f pkgs/top-level/release.nix release-checks` manages to run `ollama-{rocm,cuda}` on a platform other than linux when the system it's run on is linux. Do you know if it uses virtual machines?
