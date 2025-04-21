From: "hsjobeki" <hsjobeki@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] modules: Add `_prefix` module argument, improve error, add docs
Date: Mon, 21 Apr 2025 09:00:38 +0000
Message-ID: <398839.c2817982415@nixpkgs.nixlore.dev>
In-Reply-To: <398839@nixpkgs.nixlore.dev>
References: <398839@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/398839#issuecomment-2817982415
X-GitHub-Login: hsjobeki
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit



> My main goal is to improve the error message, roughly:
> 
> ```diff
>  error: Expected a module, but found a value of type "nixops4ResourceType", while trying to load a module into /nix/store/bwhrd98iy2k10km9b7m7h2w6dwgslf66-source/example/flake.nix.
> +, while trying to load a module into nixops4Deployments.default.resources.foo.
> ```
> 
> and of course it needs to include tests and documentation.

Very cool. i had the same problem already when using `submoduleWith`.

Two questions from me:
- Does this work with `submoduleWith` ?
- Should  `_prefix` allow the same logic as `specialArgs._class` (conditional imports) and therefore also be passed down as specialArg?
