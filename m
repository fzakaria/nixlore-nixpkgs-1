From: "networkhermit" <networkhermit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/avahi-daemon: make mdns optional and off by default in nssDatabases.hosts to avoid slow dns resolution
Date: Fri, 01 Mar 2024 13:22:23 +0000
Message-ID: <291108.c1973192675@nixpkgs.nixlore.dev>
In-Reply-To: <291108@nixpkgs.nixlore.dev>
References: <291108@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/291108#issuecomment-1973192675
X-GitHub-Login: networkhermit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Related: [iputils/iputils#491](https://github.com/iputils/iputils/issues/491)

@Atemu Hello!

Have you noticed similar issue with other tools besides `ping`? Anyway, as `ping` is so ubiquitous and the full `mdns` (non-minimal) nss module [should be rarely needed](https://lists.fedorahosted.org/archives/list/devel@lists.fedoraproject.org/thread/WCZ73YQYF7ULX674Q72DCJQV7M5C6VRY/?sort=date), it is still helpful to disable that on the nixos side.

P.S.

While I use `system.nssDatabases.hosts = lib.mkAfter ["[!UNAVAIL=return]"];` to bypass the final `mdns` entry in `nsswitch.conf`, I'm still wondering if there is some nix expression to just remove the final `mdns` entry. Is it possible to achieve that on `configuration.nix`? (I'm not a long time nix user.)
