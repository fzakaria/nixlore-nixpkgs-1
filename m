From: "PhDyellow" <PhDyellow@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] ryzen-monitor-ng: excise (obsolete) binaries from upstream source
Date: Fri, 10 May 2024 07:20:11 +0000
Message-ID: <310507.c2104060532@nixpkgs.nixlore.dev>
In-Reply-To: <310507@nixpkgs.nixlore.dev>
References: <310507@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/310507#issuecomment-2104060532
X-GitHub-Login: PhDyellow
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> `fetchFromGitHub` creates a FOD (Fixed Output Derivation), and `lib.cleanSource` works by reading directory in Nix eval process (`builtins.readDir`), not in build process, so you end up making eval process relying on the artifact in store, as so called IFD (Input From Derivation). Currently IFD is not allowed in Nixpkgs due to backward compatibility and Hydra's heavy workload.
> 
> The most appropriate approach here is to delete these binaries in `postPatch` or `preBuild`. If you are writing flake in the upstream source code repository, using `lib.cleanSource` can indeed solve the problem.

Thanks for that, I've learned something. I think I know what to do from here.
