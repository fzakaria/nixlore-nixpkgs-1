From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] yosys: 0.38 -> 0.40
Date: Mon, 24 Jun 2024 23:50:04 +0000
Message-ID: <297531.c2187646675@nixpkgs.nixlore.dev>
In-Reply-To: <297531@nixpkgs.nixlore.dev>
References: <297531@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/297531#issuecomment-2187646675
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

i ended up playing around with this, and made this updater for abc:
```nix
  # updates to the latest tag, but the tags in this fork are unofficial
  # and the git ref is needed by yosys
  passthru.updateScript = writeShellScript "update-abc" ''
    set -euo pipefail
    repo=${finalAttrs.src.owner}/${finalAttrs.src.repo}
    rev="$(${lib.getExe gh} api repos/$repo/tags --jq '.[0].commit.sha')"
    date="$(${lib.getExe gh} api repos/$repo/commits/$rev --jq '.commit.committer.date' | cut -dT -f1)"
    ${lib.getBin common-updater-scripts}/bin/update-source-version ''${UPDATE_NIX_ATTR_PATH:-abc-verifier} 0-unstable-$date --rev=$rev "$@"
  '';
```
