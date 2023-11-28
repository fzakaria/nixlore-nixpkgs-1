From: "ostrolucky" <ostrolucky@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: virtualisation.containers.enable=true && virtualisation.podman.enable=false causes network connectivity fail in containers run by root
Date: Tue, 28 Nov 2023 20:56:04 +0000
Message-ID: <270711.c1830721799@nixpkgs.nixlore.dev>
In-Reply-To: <270711@nixpkgs.nixlore.dev>
References: <270711@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/270711#issuecomment-1830721799
X-GitHub-Login: ostrolucky
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

After some more digging, `podman` under userspace is implicitly using `--network=slirp4netns` instead of under root, where it uses `--network=bridge`. With the former, it creates tap0 interface and doesn't go through real net stat, which bypasses the VPN. Latter goes through net stat, so through VPN and that's where is the problem.

This can be solved by either of these:
- Run root container with --network=slirp4netns
- Exclude VPN on podman network namespace. hide.me client vpn supports this via -s argument
