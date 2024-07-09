From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] ollama: smaller cuda plus minor simplifications
Date: Tue, 09 Jul 2024 23:02:20 +0000
Message-ID: <324659.rc1671335008@nixpkgs.nixlore.dev>
In-Reply-To: <324659.rc1670596585@nixpkgs.nixlore.dev>
References: <324659@nixpkgs.nixlore.dev> <324659.rc1670596585@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/324659#discussion_r1671335008
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/ollama.nix b/nixos/tests/ollama.nix
> @@ -32,6 +32,7 @@ in
>      };
>  
>      cuda = { ... }: {
> +      nixpkgs.config.allowUnfree = true;

> Again, why not? Not all unfree licenses restrict redistribution of binaries or other build artifacts. Does cuda?

Ofborg won't be able to substitute because the official hydra doesn't build unfree, and the official hydra doesn't build unfree because last time the proposal met a quite a bit of opposition (e.g. https://discourse.nixos.org/t/petition-to-build-and-cache-unfree-packages-on-cache-nixos-org/, but there were discussions before and after). Not that this is set in stone, but also this is probably OK if we can rely on the nix-community hydra instead. Ofborg and CI are yet to be figured out

> Yeah, I agree. I don't actually know who any of those people are, though. Do you?

One could start by (asking, again, advice from the broader contributor community, the infra team, the foundation people, and) posting a proposal on discourse, arguing that there's no legal threat (is there?) in just having Ofborg test the unfree stuff without redistribution (is there?) so why don't we just enable it.

If that meets opposition, we look for an opportunity to run (or co-host) a separate ofborg-like CI instance that could be integrated with github...
