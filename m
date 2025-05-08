From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] applyPatches: unbreak support for path-like sources
Date: Thu, 08 May 2025 07:29:11 +0000
Message-ID: <405148.c2862056838@nixpkgs.nixlore.dev>
In-Reply-To: <405148@nixpkgs.nixlore.dev>
References: <405148@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/405148#issuecomment-2862056838
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

tested with
```nix
nix-repl> applyPatches {
            name = "asd";
            src = builtins.fetchTarball {
              url = "https://github.com/NixOS/nixpkgs/archive/6814b2f572ca851a9142b2f2f34db0a14838ee49.tar.gz";
            };
            postPatch = "true";
          }
«derivation /nix/store/ha339gzh05scywjp7l2aj61y1zvqy26q-asd.drv»

nix-repl> applyPatches {
            src = /home/pbsds/tmp/repos/taplo;
            postPatch = "true";
          }
«derivation /nix/store/km9cn45p98qdxa9cljaic8dn8yc06hwh-taplo-patched.drv»

nix-repl> applyPatches {
            name = "tmp";
            src = "/tmp";
            postPatch = "true";
          }
«derivation /nix/store/dm8kqk8szbr526czbdlzvxbjg0f0hvdi-tmp.drv»
```
