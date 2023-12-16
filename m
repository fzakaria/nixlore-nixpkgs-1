From: "zopieux" <zopieux@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: llama-cpp
Date: Sat, 16 Dec 2023 15:48:07 +0000
Message-ID: <272569.c1858848036@nixpkgs.nixlore.dev>
In-Reply-To: <272569@nixpkgs.nixlore.dev>
References: <272569@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/272569#issuecomment-1858848036
X-GitHub-Login: zopieux
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Or alternatively to patching nixpkgs itself, which is annoying, here as a dependency of ollama:

```nix
with pkgs; (ollama.override { llama-cpp = (llama-cpp.override { stdenv = gcc11Stdenv; }); }
```
