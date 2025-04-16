From: "ofalvai" <ofalvai@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] deno: 2.2.8 -> 2.2.10
Date: Wed, 16 Apr 2025 06:33:23 +0000
Message-ID: <398057.c2808529155@nixpkgs.nixlore.dev>
In-Reply-To: <398057@nixpkgs.nixlore.dev>
References: <398057@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/398057#issuecomment-2808529155
X-GitHub-Login: ofalvai
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`postPatch` phase is still broken:
```
       > Executing cargoSetupPostUnpackHook
       > Finished cargoSetupPostUnpackHook
       > Running phase: patchPhase
       > substituteStream() in derivation deno-2.2.9: ERROR: pattern libffi\ =\ \"=3.2.0\" doesn't match anything in file 'Cargo.toml'
```

This is going to be a recurring issue, maybe it would be better to manipulate Cargo.toml with a tool like `jq`/`yq` instead of pattern-matching. See [this diff](https://github.com/NixOS/nixpkgs/pull/394401/files) for a recent example.
