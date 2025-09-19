From: "nvmd" <nvmd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Provide `key` attribute for anonymous modules created with mkRemovedOptionModule and mkRenamedOptionModule
Date: Fri, 19 Sep 2025 21:08:51 +0000
Message-ID: <398456.c3313809449@nixpkgs.nixlore.dev>
In-Reply-To: <398456@nixpkgs.nixlore.dev>
References: <398456@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/398456#issuecomment-3313809449
X-GitHub-Login: nvmd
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

That would be the most intuitive, but `disabledModules` doesn't unfortunately accept modules.
I guess the naive implementation of such functionality would involve extracting `key` from the module, which wouldn't be ideal, as it would require effectively instantiating the anonymous module just to get its `key`.

```nix
{ options, ... }: {
  disabledModules = [
     { key = (mkRemovedOptionModule ["boot" "loader" "raspberryPi"]){options}).key; }
  ];
}
```

But again, anonymous modules produced by `mkRemovedOptionModule` and `mkRenamedOptionModule` doesn't contain `key` at all.

I think populating the `key` as specified in the documentation is a good first incremental step towards a more intuitive and usable `disabledModules` interface.
