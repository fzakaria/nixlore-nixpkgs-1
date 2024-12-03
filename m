From: "MrQubo" <MrQubo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/ananicy: impossible to use ananicy-cpp with bpf enabled on hardened kernel
Date: Tue, 03 Dec 2024 14:03:48 +0000
Message-ID: <360957.c2514648251@nixpkgs.nixlore.dev>
In-Reply-To: <360957@nixpkgs.nixlore.dev>
References: <360957@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/360957#issuecomment-2514648251
X-GitHub-Login: MrQubo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

After some though I think we could use tracefs solution by default. Debugfs is probably disabled in hardened kernel just to reduce attack surface. Tracefs interface is designed in a way that it shouldn't leak any kernel information to non-root user. And the systemd creates mountpoint with permissions `700` anyway. If the potential attacker where to bypass file permissions than there are many other potential leaks, thus enabling tracefs won't make system less secure.
