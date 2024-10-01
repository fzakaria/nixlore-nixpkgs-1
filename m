From: "charmoniumQ" <charmoniumQ@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: python3Packages.pyarrow segmentation faults depening on import order
Date: Tue, 01 Oct 2024 05:43:24 +0000
Message-ID: <326230.c2384850145@nixpkgs.nixlore.dev>
In-Reply-To: <326230@nixpkgs.nixlore.dev>
References: <326230@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/326230#issuecomment-2384850145
X-GitHub-Login: charmoniumQ
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm hitting a very similar fault:

```py
import polars
import sklearn
```

causes segmentation fault

```py
import sklearn
import polars
```

is completely fine.

I'm using Nixpkgs `ef7226d68ba45b2de3e428e5d4bb4532caffec7b`.

```
$ nix-info
system: "x86_64-linux", multi-user?: yes, version: nix-env (Nix) 2.25.0pre20240920_ca3fc169, nixpkgs: /home/sam/.nix-defexpr/channels/nixpkgs
```
