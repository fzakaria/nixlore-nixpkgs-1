From: "wahjava" <wahjava@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] systemd: 254.6 -> 255.2
Date: Tue, 16 Jan 2024 23:13:37 +0000
Message-ID: <265951.c1894670467@nixpkgs.nixlore.dev>
In-Reply-To: <265951@nixpkgs.nixlore.dev>
References: <265951@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/265951#issuecomment-1894670467
X-GitHub-Login: wahjava
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I don't understand why the ofborg `Check whether nix files are parseable` job fails. Can someone help me out here?

    | jq '.[] | select(.status != "removed" and (.filename | endswith(".nix"))) | .filename' \

in the preceding step of the task outputs quoted file names, e.g. `"nixos/modules/system/boot/luksroot.nix"` which are passed to `nix-instantiate` verbatim. To reproduce:

    ❯ file='"nixos/modules/system/boot/luksroot.nix"'
    ❯ foo="$(nix-instantiate --parse "$file")"
    error: path '/nixpkgs/"nixos/modules/system/boot/luksroot.nix"' does not exist

For a fix, `s/jq/jq -r/`
