From: "pedorich-n" <pedorich-n@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/16] netdata: 1.44.3 -> 1.45.3
Date: Mon, 29 Apr 2024 02:05:58 +0000
Message-ID: <298641.c2081778410@nixpkgs.nixlore.dev>
In-Reply-To: <298641@nixpkgs.nixlore.dev>
References: <298641@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/298641#issuecomment-2081778410
X-GitHub-Login: pedorich-n
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Hmm, we already have a bunch of things we have in systemd's unit path, I'm not sure what does that buy us? Putting it in the netdata package means rebuilding the package, putting it in the service means rebuilding the service unit.

I agree. It just feels weird that we set some runtime dependencies in the package and many others in the service. The package without service is not self-sufficient.
Personally, I think something `pkgs.netdata.withRuntimeDepedencies` would make sense. It would create another derivation wrapping the `netdata` package with extra apps in the `PATH`. 
But I don't know if that's in the spirit of NixOS and if it is, then it's probably better done in a separate PR anyway.
