From: "DerRockWolf" <DerRockWolf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Provide `key` attribute for anonymous modules created with mkRemovedOptionModule and mkRenamedOptionModule
Date: Fri, 22 Aug 2025 18:18:45 +0000
Message-ID: <398456.c3215228383@nixpkgs.nixlore.dev>
In-Reply-To: <398456@nixpkgs.nixlore.dev>
References: <398456@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/398456#issuecomment-3215228383
X-GitHub-Login: DerRockWolf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > ```nix
> > disabledModules = [
> >     { key = "removedOptionModule#boot_loader_raspberryPi"; }
> >   ];
> > ```
> 
> I believe it's possible to use:
> 
> > ```nix
> > disabledModules = [
> >     (mkRemovedOptionModule ["boot" "loader" "raspberryPi"])
> >   ];
> > ```

Sadly not:
```
error: Each disabledModules item must be a path, string, or a attribute set with a key attribute, or a value supported by toString. However, one of the disabledModules items in `/nix/store/kqr7dsd6r4pcfi2rxkg2lz413qkqkyn5-source/hosts/hn-pi-0/configuration.nix` is none of that, but is of type lambda.
```

So this PR is still required.
