From: "osnyx" <osnyx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nginx: avoid restarts and reload whenever possible
Date: Mon, 21 Oct 2024 23:37:59 +0000
Message-ID: <349604.c2427927318@nixpkgs.nixlore.dev>
In-Reply-To: <349604@nixpkgs.nixlore.dev>
References: <349604@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/349604#issuecomment-2427927318
X-GitHub-Login: osnyx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for the idea with `/run/current-system`, that's a possibility indeed. Although this requires `nginx` to be in `environment.systemPackages`, while it is not really the idea of NixOS that you need to put service binaries into the global PATH. "Fortunately" nginx binary reloading requires stable paths to the executables anyways, so we're already creating symlinks to the binaries somewhere.

Judging based on this recommendation, the approach for tackling this restarts vs. reloads issue appears to be trying to avoid all changes to the unit file in reload cases, e.g. by introducing stable points of indirection (loosely coupled systemd units, stable symlink entry points).
