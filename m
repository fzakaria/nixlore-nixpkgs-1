From: "Enzime" <Enzime@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linux-builder: support `x86_64-linux` on `aarch64`
Date: Mon, 23 Oct 2023 13:13:01 +0000
Message-ID: <262021.c1775164562@nixpkgs.nixlore.dev>
In-Reply-To: <262021@nixpkgs.nixlore.dev>
References: <262021@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/262021#issuecomment-1775164562
X-GitHub-Login: Enzime
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I'm concerned that this might lock mac users into a solution with [worse](https://stackoverflow.com/questions/73605175/why-cant-qemu-get-even-close-to-rosetta-2s-performance-when-translating-x86-to) performance, only some people knowing that it's slower than necessary and even fewer people knowing how to fix it.
> 
> What I recall from @sandydoo is that Rosetta 2 can run in Apple Virtualization Framework but not QEMU. See [virtualisation.rosetta.enable](https://search.nixos.org/options?channel=unstable&show=virtualisation.rosetta.enable&from=0&size=50&sort=relevance&type=packages&query=utm).
> 
> What if we could launch UTM instead of qemu? It [seems](https://ryan.himmelwright.net/post/utmctl-nearly-headless-vms/) to have gained a CLI recently.

As the `linux-builder` is ephemeral, my preference would be to merge this despite being slow and leaving it as future work to speed it up which could be done without changing the interface.

Another way we could speed this up in the future is building QEMU with Virtualization support and using Rosetta (currently the patchset isn’t mainlined and don’t yet have the correct entitlements necessary to run Rosetta).
