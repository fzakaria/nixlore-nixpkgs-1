From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] trivial: make symlinkJoin support pname+version alone
Date: Fri, 27 Sep 2024 23:36:25 +0000
Message-ID: <344645.c2380286064@nixpkgs.nixlore.dev>
In-Reply-To: <344645@nixpkgs.nixlore.dev>
References: <344645@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/344645#issuecomment-2380286064
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> 1. Better error message if nothing is specified.

Done

> 2. Better error message if name AND pname || version is specified

This is not an error in mkDerivation

> 3. Better error message if pname but not version is specified and vice versa

`1` already partially covers this. Handling this request in full is possible, but I'm not sure if I like it:

```nix
assert lib.assertMsg (args_ ? pname && args_ ? version)
  "symlinkJoin requires either a `name` OR `pname` and `version`, found: ${lib.concatStringsSep ", " (lib.filter (lib.flip builtins.elem ["name" "pname" "version"]) (lib.attrNames args_))}";
"${args_.pname}-${args_.version}"
```

> 4. Don't pass through the pname or version into runCommand's derivationArgs (name already omitted)

That would mean not setting `finalPackage.pname` and `finalPackage.version`, which is the current behaviour and the entire reason why you want to provide these args
