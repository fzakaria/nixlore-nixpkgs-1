From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] deno: enable tests
Date: Mon, 17 Mar 2025 14:53:05 +0000
Message-ID: <384838.c2729819665@nixpkgs.nixlore.dev>
In-Reply-To: <384838@nixpkgs.nixlore.dev>
References: <384838@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/384838#issuecomment-2729819665
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > Also, by how much do you think this affects build times? Since the deno build is already very long due to the time spent linking.
> 
> Build times on my MacBook M3 Pro:
> 
> * without tests: 11m
> * with tests: 16m
> 
> We could also add `requiredSystemFeatures = [ "big-parallel" ];` to this derivation, I think it's justified.

I don't agree with that. big-parallel is for things like browsers which take hours to build on normal hardware. eg https://hydra.nixos.org/build/292051937#tabs-buildsteps
