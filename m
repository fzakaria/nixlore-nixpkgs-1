From: "RossComputerGuy" <RossComputerGuy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] pkgs/top-level/config.nix: add selinux support
Date: Sun, 06 Apr 2025 07:24:18 +0000
Message-ID: <396168.c2781282134@nixpkgs.nixlore.dev>
In-Reply-To: <396168@nixpkgs.nixlore.dev>
References: <396168@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/396168#issuecomment-2781282134
X-GitHub-Login: RossComputerGuy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> As @arianvp mentioned, SELinux support in Nix is broken, and unlikely to be fixed any time soon, if ever ([NixOS/rfcs#41](https://github.com/NixOS/rfcs/pull/41), [NixOS/nix#2670](https://github.com/NixOS/nix/pull/2670)).

Yeah, that's why I'm working on this project and why it's locked behind a config option.

> Given this, I'm not sure I see the value in this config option, even on non-NixOS. At a minimum, I guess packages can then introspect runtime SEPolicy stuff? But I doubt many do that.

I don't think it's just introspection stuff but the idea is this would switch everything to use SELinux. Like systemd will run things in different contexts and it looks like Postgres does a similar thing. It's not really introspection stuff. We could just enable it by default on all packages but with the stats of things, I think locking it behind an option is currently the best route. Especially with packages not agreeing on a common attribute name.
