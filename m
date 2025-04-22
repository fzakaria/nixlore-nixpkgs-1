From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] darwin.moltenvk: fix the eval on `linux`
Date: Tue, 22 Apr 2025 21:04:54 +0000
Message-ID: <400739.c2822482256@nixpkgs.nixlore.dev>
In-Reply-To: <400739@nixpkgs.nixlore.dev>
References: <400739@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/400739#issuecomment-2822482256
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Shouldn't the `meta.platforms` line guard against it? I've fixed other interpolation issues that way.

I think it depends on the attributes. Today `stdenv.mkDerivation` does not insert platform evaluation into every single attribute (maybe it should, but I suspect there are circular dependencies). As a result some attributes are accessible for everyone:

```
nix-repl> darwin.moltenvk.version
"1.2.11"
```

and some are not:

```
nix-repl> darwin.moltenvk.outPath
 error: Package ‘MoltenVK-1.2.11’ in pkgs/by-name/mo/moltenvk/package.nix:205 is not available on the requested hostPlatform:
         hostPlatform.config = "x86_64-unknown-linux-gnu"
         package.meta.platforms = [
           "x86_64-darwin"
           "aarch64-darwin"
         ]
```
