From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.planetary-computer: init at 1.0.0
Date: Thu, 27 Feb 2025 17:08:04 +0000
Message-ID: <383347.c2688588073@nixpkgs.nixlore.dev>
In-Reply-To: <383347@nixpkgs.nixlore.dev>
References: <383347@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/383347#issuecomment-2688588073
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > * If this is only a package/application, move it to `pkgs/by-name/pl/planetary-computer/package.nix` and use `buildPythonApplication`
> > * If it is also a python library, that you can `import`, then leave it there, but create a `pkgs/by-name/pl/planetary-computer/package.nix` file with:
> >   ```nix
> >   { python3Packages }: with python3Packages; toPythonApplication planetary-computer
> >   ```
> 
> Thanks @GaetanLepage !
> 
> It's a python library basically, however the `cli` only has one command [`configure` ](https://github.com/microsoft/planetary-computer-sdk-for-python/blob/main/planetary_computer/scripts/cli.py) which is for setting the `subscription key` which one can also set via environment variable during runtime programmatically, apart from that cli seems to have no other purpose, given that the cli has basically limited usability do you still suggest to add it as `pythonApplication` ?

In this case I would say no indeed.
