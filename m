From: "MrQubo" <MrQubo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ananicy-cpp service failure on hardened kernel
Date: Sat, 27 Jul 2024 20:32:46 +0000
Message-ID: <327382.c2254247573@nixpkgs.nixlore.dev>
In-Reply-To: <327382@nixpkgs.nixlore.dev>
References: <327382@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/327382#issuecomment-2254247573
X-GitHub-Login: MrQubo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The problem with debugs/tracefs is that it seems like there's no nixos way to check for debufs/tracefs.

I was thinking of adding option `services.ananicy-cpp.withBpf` which would default to false on hardened and true otherwise. With `boot.tracefs` we could add an assert for `withBpf -> (boot.tracefs.enabled || boot.debugfs.enabled)`.
