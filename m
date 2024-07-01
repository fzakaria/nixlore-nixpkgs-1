From: "chayleaf" <chayleaf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/25] gradle: add setup hook
Date: Mon, 01 Jul 2024 11:59:26 +0000
Message-ID: <272380.c2199954773@nixpkgs.nixlore.dev>
In-Reply-To: <272380@nixpkgs.nixlore.dev>
References: <272380@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/272380#issuecomment-2199954773
X-GitHub-Login: chayleaf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Update scripts can now be created like this:

```nix
passthru.updateScript = _experimental-update-script-combinators.sequence [
  (gitUpdater { rev-prefix = "v"; } // { attrPath = pname; })
  finalAttrs.passthru.updateDeps
];
```

I think I won't document this since `_experimental-update-script-combinators` is, well, experimental
