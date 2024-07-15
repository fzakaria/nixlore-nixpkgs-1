From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] etebase-server: use buildPythonApplication, default to withLdap = false
Date: Mon, 15 Jul 2024 08:23:45 +0000
Message-ID: <326398.r2177122151@nixpkgs.nixlore.dev>
In-Reply-To: <326398@nixpkgs.nixlore.dev>
References: <326398@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/326398#pullrequestreview-2177122151
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This package almost works in an ugly way.

This is in `top-level/all-packages.nix`

```
etebase-server = with python3Packages; toPythonApplication etebase-server;
```

This is in `top-level/python-packages.nix`:

```
etebase-server = callPackage ../servers/etebase { };
```

I just don't know why we have to shoot our foot like this. The better way is just putting it in `by-name`, and if it is still used as a module, use `toPythonModule` in `python-packages.nix`. This PR only makes it more confusing to read, because normally people think of python2 when seeing `python` (because top-level `python` is python2)
