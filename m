From: "chiroptical" <chiroptical@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] erlang_27: init 27.0; erlang_27-rc3: remove
Date: Fri, 24 May 2024 13:04:01 +0000
Message-ID: <313173.c2129489685@nixpkgs.nixlore.dev>
In-Reply-To: <313173@nixpkgs.nixlore.dev>
References: <313173@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/313173#issuecomment-2129489685
X-GitHub-Login: chiroptical
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> It looks like erlang 27 depends on erlang 26 inside beam_packages.nix:
> 
> 
> 
> https://github.com/NixOS/nixpkgs/blob/86e62b8133807f3d12836348c6e29e8e4169bcbd/pkgs/top-level/beam-packages.nix#L49
> 
> 
> 
> Is this intentional?

It is actually. Ex_doc is built using Erlang 26 (because we don't yet have Erlang 27) and then used as an input to Erlang 27 to build the documentation. 

Is it ideal? Maybe not, but it was an intentional decision. We could instead just get the ex_doc binary instead of building it. (FWIW, this could also be a misunderstanding on how Elixir packages are built). Happy to fix if you have suggestions!
