From: "GGG-KILLER" <GGG-KILLER@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nexusmods-app: 0.4.1 -> 0.5.2
Date: Fri, 21 Jun 2024 00:45:54 +0000
Message-ID: <318647.c2181787277@nixpkgs.nixlore.dev>
In-Reply-To: <318647@nixpkgs.nixlore.dev>
References: <318647@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/318647#issuecomment-2181787277
X-GitHub-Login: GGG-KILLER
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

 > #### Desktop files don't seem to be installed
> 
> I don't mean the nxm mimetype association done at runtime, rather the ones templated at build time.
> 
> I assume I should be able to find these in `result/share` after running `nix build .#nexusmods-app`?

`buildDotnetModule` doesn't do anything special with respect to those, it'd have to be something in the nexus app csproj itself that generates the `.desktop` files for other tools to find it.

> #### I can't figure out how to launch the UI
> 
> `nix run .#nexusmods-app -- --help` works fine, and some other commands like `nix run .#nexusmods-app -- associate-nxm`.
> 
> However `nix run .#nexusmods-app` and `nix run .#nexusmods-app -- as-main-ui` both do nothing.
> 
> I suspect I am missing something or hitting an upstream bug?

It could be that our build command is still different from the one that is run on upstream, if they have verbose build logs it'd be good to check the actual command being ran and compare to ours
