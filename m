From: "lassulus" <lassulus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] WIP: implement a secret vars store in nixpkgs
Date: Fri, 24 Apr 2026 09:52:17 +0000
Message-ID: <370444.c4312260634@nixpkgs.nixlore.dev>
In-Reply-To: <370444@nixpkgs.nixlore.dev>
References: <370444@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/370444#issuecomment-4312260634
X-GitHub-Login: lassulus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> one outstanding challenge i see with this, having used the flake repo for a while now, is that configurations using this are not reproducible: they depend on state from the generated secrets, meaning that switching to such a configuration in practice involves first switching to a configuration generating the credentials without yet depending on them.
> 
> whether that is something that can be adequately addressed is something I've yet to find a satisfying answer to - but if we want this handled in nixpkgs, I think that would be the main challenge here.

This is mostly a backend specific limitation. My idea is to have the declaration how secrets can be generated upstream in nixpkgs (mainly the options), and users can easily implement their own backend. 

The current implementation of the on-machine would not be deployed first and then run, usually you would do something like `nix run $myFlake#nixosConfigurations.mymachine.config.system.build.generate-vars` on the target machine. Maybe this would be more obvious if we don't expose the vars generation script in environment.systemPackages.

 Maybe we should work on a more simple example backend in nixpkgs than the on-machine one, since this one has a few challenges with remote machines and public vars back propagation?
