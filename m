From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nexusmods-app: init at 0.4.1
Date: Fri, 31 May 2024 11:07:50 +0000
Message-ID: <270372.c2141791443@nixpkgs.nixlore.dev>
In-Reply-To: <270372@nixpkgs.nixlore.dev>
References: <270372@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/270372#issuecomment-2141791443
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think this quote from [Packaging a Dotnet Application](https://github.com/NixOS/nixpkgs/blob/master/doc/languages-frameworks/dotnet.section.md?rgh-link-date=2024-05-31T10%3A48%3A39Z#packaging-a-dotnet-application-packaging-a-dotnet-application) might help be relevant?

> * `nugetDeps` takes either a path to a `deps.nix` file, or a derivation. The `deps.nix` file can be generated using the script attached to `passthru.fetch-deps`. If the argument is a derivation, it will be used directly and assume it has the same output as `mkNugetDeps`.

Perhaps there is something wrong with the "default" fetch-deps script and you need to add your own to `passthru`?\
Or alternatively, maybe assigning a derivation to `nugetDeps` instead of using a `deps.nix` file would work?

I'm just spitballing though, I'm afraid.
