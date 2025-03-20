From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_000/100]_GNOME:_47_=E2=86=92_48?=
Date: Thu, 20 Mar 2025 07:59:36 +0000
Message-ID: <386514.c2739501763@nixpkgs.nixlore.dev>
In-Reply-To: <386514@nixpkgs.nixlore.dev>
References: <386514@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/386514#issuecomment-2739501763
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@bobby285271 Do you have enough packages built? If so, could you, or anyone else try to collect data for https://gitlab.gnome.org/GNOME/gjs/-/issues/681#note_2385041 Unfortunately, I won't be able to access my home computer until friday.
```shell
#!/usr/bin/env nix-shell
#!nix-shell -I nixpkgs=channel:nixos-unstable -p fd -p yq -p jq -p nix-index -i bash

# There are three branches (A/B/C) available, uncomment them as desired.

# A: Rebuild nix-locate index (run if not done recently).
# NIX_PATH=nixpkgs=channel:nixos-unstable nix-index

# A: List all existing packages containing gir files.
# nix-locate --top-level '.gir' | cut -f1 -d' ' | sort -u > gir-packages.txt

# B: Or just list packages to be built explicitly (if you want to minimize the number of builds).
# printf "gtk3.dev\nglib.dev\ngobject-introspection.dev\npango.dev\nharfbuzz.dev\ntinysparql.dev" > gir-packages.txt

# A/B: Build all packages selected above.
# nix-build --keep-going $(cat gir-packages.txt | sed 's/^/-A /g')

# A/B: Find gir files in the built packages.
# fd --extension gir . result* > gir-files-unique.txt

# C: Find gir files in Nix store (any version).
# fd --extension gir . /nix/store > gir-files.txt

# C: Take the last version of each GIR.
# jq --raw-input --raw-output '[inputs | split("/")] | group_by(last) | map(sort_by(nth(3) | split("-")[1:]) | last | join("/")) | .[]' < gir-files.txt > gir-files-unique.txt

# List multiplicious getters
for gir in $(cat gir-files-unique.txt); do
    echo $gir:
    xq --arg gir "$gir" '[.repository.namespace.class | if type != "array" then [.] else . end | .[] as $class | $class.method? | if type != "array" then [.] else . end | .[] | select(."@glib:get-property") | {class: $class."@name", method: .["@name"], property: .["@glib:get-property"], "gir": $gir}] | group_by([.class, .property]) | .[] | select(length > 1)' "$gir"
done
```
