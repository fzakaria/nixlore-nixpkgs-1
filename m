From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos: add boot.isVM option
Date: Tue, 18 Mar 2025 10:50:48 +0000
Message-ID: <390897.c2732670350@nixpkgs.nixlore.dev>
In-Reply-To: <390897@nixpkgs.nixlore.dev>
References: <390897@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/390897#issuecomment-2732670350
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> So the analogy is backwards. The option should be named something more indicative of the fact that users should set it to turn a module on. virtualisation.enable would be conventional, but that's probably too generic and might cause people to mistake it for "This is how I enable KVM hosting on my desktop".

An alternative would be to move the qemu-vm.nix options from the top-evel to something like `virtualisation.nixos` and then add an `virtualisation.nixos.enable`.

>  Seems like a big footgun. Something that so fundamentally changes the nature of the nixos configuration seems like something that should be an import, not an enable style option.

Ok, but I think the current situation is worse: the options are documented, interspersed with unrelated modules using the same namespace, not enabled by default and it's not clear that you have to import qemu-vm.nix to use them. I've see at least a dozen posts about this on the forum.
