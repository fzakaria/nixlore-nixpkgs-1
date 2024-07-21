From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] multiout: add output{static,include}
Date: Sun, 21 Jul 2024 20:03:01 +0000
Message-ID: <328888.rc1685803711@nixpkgs.nixlore.dev>
In-Reply-To: <328888.patch.bafc42f81cd7@nixpkgs.nixlore.dev>
References: <328888@nixpkgs.nixlore.dev> <328888.patch.bafc42f81cd7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/328888#discussion_r1685803711
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/setup-hooks/multiple-outputs.sh b/pkgs/build-support/setup-hooks/multiple-outputs.sh

As we feared, there are packages which have `.dev` outputs in `nativeBuildInputs` and now fail to propagate the legit executables: https://gist.github.com/GrahamcOfBorg/6dbe4c956ac330f7b6fd08f0a8cb9e80#file-ofborg-eval-lib-tests-L2302-L2314

```
nix-repl> map (x: with x; "${name}-${outputName}" ) shadow.nativeBuildInputs  
[ "autoreconf-hook-out" "bison-3.8.2-out" "flex-2.6.4-out" "docbook-xml-4.5-out" "docbook-xsl-nons-1.79.2-out" "itstool-2.0.7-out" "libxml2-2.12.7-dev" "libxslt-1.1.41-dev" "pkg-config-wrapper-0.29.2-out" ]
nix-repl> libxslt.outputs
[ "bin" "dev" "out" "doc" "devdoc" "py" ]
```

Here `libxslt-1.1.41-dev` used to propagate `bin`
