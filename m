From: "ElvishJerricco" <ElvishJerricco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos: add boot.isVM option
Date: Tue, 18 Mar 2025 10:01:53 +0000
Message-ID: <390897.c2732465404@nixpkgs.nixlore.dev>
In-Reply-To: <390897@nixpkgs.nixlore.dev>
References: <390897@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/390897#issuecomment-2732465404
X-GitHub-Login: ElvishJerricco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This seems backwards compared to `isContainer`. With `isContainer`, it's set to `true` by the module that implements the container guest environment. The analogous module in this case is `qemu-vm.nix`. It's intended as a readonly variable that other modules can use to do certain things differently in a container. i.e. To be analogous to `isContainer`, `qemu-vm.nix` would set `isVM = true;` and then other modules would read `isVM` to determine whether to change behavior based on being in a VM. Other types of VM guest modules could also set `isVM` to give the same signal.

So the analogy is backwards. The option should be named something more indicative of the fact that users should set it to turn a module on. `virtualisation.enable` would be conventional, but that's probably too generic and might cause people to mistake it for "This is how I enable KVM hosting on my desktop".

Finally, I'm still not sure this is a good idea. It's really weird to create an option that results in the `system.build.toplevel` attribute being useless on its own, since you need to actually use the `system.build.vm` attribute. Seems like a big footgun. Something that so fundamentally changes the nature of the nixos configuration seems like something that should be an import, not an `enable` style option.
