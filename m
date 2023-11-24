From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: better retrieval of "parallel" setting in maintainers/scripts/rebuild-amount.sh
Date: Fri, 24 Nov 2023 11:26:26 +0000
Message-ID: <269616@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/269616
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
I wish I had discover the cool maintainers/scripts/rebuild-amount.sh before. 

I tried to use it but got surprised by this code
```
# A slightly hacky way to get the config.
parallel="$(echo 'config.rebuild-amount.parallel or false' | nix-repl . 2>/dev/null \
            | grep -v '^\(nix-repl.*\)\?$' | tail -n 1 || true)"

echo "Estimating rebuild amount by counting changed Hydra jobs (parallel=${parallel:-unset})."
```

nix-locate bin/nix-repl returns an emacs package. And I couldn't find a config.rebuild-amount.parallel setting in nixpkgs.
Wouldn't it be simpler to pass the setting on the command line ?

I haven't tested its impact on the script running time but I expect it makes a difference

git blames @vcunat ;)

EDIT: wouldn't it be great if the script could
- output the time it took
- memory profile, like max memory used ?

---
GitHub: https://github.com/NixOS/nixpkgs/issues/269616
