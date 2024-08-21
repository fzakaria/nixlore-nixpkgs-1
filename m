From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] makePythonWriter: add doCheck toggle
Date: Wed, 21 Aug 2024 17:22:11 +0000
Message-ID: <336368.c2302598036@nixpkgs.nixlore.dev>
In-Reply-To: <336368@nixpkgs.nixlore.dev>
References: <336368@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/336368#issuecomment-2302598036
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Tested with
```nix
  passthru.tests = {
    cube = writers.writePython3 "cube" {
      libraries = [ pyopengltk ];
      doCheck = false;
    } (builtins.readFile "${src}/examples/cube.py");
  };
```
from #336360
