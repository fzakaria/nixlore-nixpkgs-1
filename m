From: "bengsparks" <bengsparks@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] compiledb: 0.10.1 -> 0.10.7
Date: Sun, 30 Mar 2025 21:03:35 +0000
Message-ID: <392607.r2728007497@nixpkgs.nixlore.dev>
In-Reply-To: <392607@nixpkgs.nixlore.dev>
References: <392607@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/392607#pullrequestreview-2728007497
X-GitHub-Login: bengsparks
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

```nix
patchPhase = ''
  substituteInPlace tests/data/multiple_commands_oneline.txt \
      --replace-fail "/bin/echo" "${coreutils}/bin/echo"
'';
```

This should be in a `postPatch` iirc; at least I've never seen `patchPhase` assigned to directly, especially as the script doesn't have `runHook prePatch` and `ruHook postPatch`.
