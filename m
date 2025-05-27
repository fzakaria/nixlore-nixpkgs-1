From: "alejandrosame" <alejandrosame@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos-render-docs/redirects: implement mass move of identifiers
Date: Tue, 27 May 2025 14:40:07 +0000
Message-ID: <411426.c2912776638@nixpkgs.nixlore.dev>
In-Reply-To: <411426@nixpkgs.nixlore.dev>
References: <411426@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/411426#issuecomment-2912776638
X-GitHub-Login: alejandrosame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Setting as draft for now because I don't actually propose to replicate the output like it is right now.

This approach is quite useful when doing bulk page changes.

For example, in the NixOS manual, migrating from

~~~
```{=include=} parts
installation/installation.md
configuration/configuration.md
administration/running.md
development/development.md
```
~~~

to 

~~~
```{=include=} parts html:into-file=//installation.installation.html
installation/installation.md
```

```{=include=} parts html:into-file=//configuration.configuration.html
configuration/configuration.md
```

```{=include=} parts html:into-file=//administration.running.html
administration/running.md
```

```{=include=} parts html:into-file=//development.development.html
development/development.md
```
~~~

took about 11s seconds for ~600 redirections

~~~
cd nixos/doc/manual

> nix-build ../../../nixos/release.nix -A manual.x86_64-linux 2>&1 | redirects mass-move-content "installation.installation.html"
Reading from stdin, waiting for pipe-able output:
Moved 47 identifiers to the new path: installation.installation.html

> nix-build ../../../nixos/release.nix -A manual.x86_64-linux 2>&1 | redirects mass-move-content "configuration.configuration.html"
Reading from stdin, waiting for pipe-able output:
Moved 442 identifiers to the new path: configuration.configuration.html

> nix-build ../../../nixos/release.nix -A manual.x86_64-linux 2>&1 | redirects mass-move-content "administration.running.html"
Reading from stdin, waiting for pipe-able output:
Moved 31 identifiers to the new path: administration.running.html

> nix-build ../../../nixos/release.nix -A manual.x86_64-linux 2>&1 | redirects mass-move-content "development.development.html"
Reading from stdin, waiting for pipe-able output:
Moved 131 identifiers to the new path: development.development.html
