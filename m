From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pkgs/by-name: remove unused rec expressions
Date: Thu, 13 Mar 2025 21:25:27 +0000
Message-ID: <389623.c2722724447@nixpkgs.nixlore.dev>
In-Reply-To: <389623@nixpkgs.nixlore.dev>
References: <389623@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/389623#issuecomment-2722724447
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> of automation for this

It is a bit of a mess but here is how i did it:
```sh
grep -R " rec " pkgs \
    | nix run nixpkgs#filterpath \
    | xargs -i sh -c "nil diagnostics {} | tr '\n' '$' | grep 'rec' | nix run nixpkgs#filterpath" \
    | tee pkgs_list
cat pkgs_lst | uniq | sort | python remove_recs.py 
```

```py
import sys

for filepath in sys.stdin:
    filepath = filepath.strip()

    with open(filepath) as f:
        c = f.read()

    with open(filepath, 'w') as f:
        f.write(c.replace(" rec ", " ", 1))
```

then using 
```sh
nix-env -I . -f . -qa '*' \
    --option restrict-eval true \
    --option allow-import-from-derivation false >/dev/null
```
until it evaluated without error :sweat_smile: 

Turns out many unused rec are at the first `rec` occurence, so i has to fixup only like 20 files
