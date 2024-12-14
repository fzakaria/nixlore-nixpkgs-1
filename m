From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] golds: 0.7.1 -> 0.7.2, gocovsh: minor refactor
Date: Sat, 14 Dec 2024 13:54:41 +0000
Message-ID: <365107.r2503879138@nixpkgs.nixlore.dev>
In-Reply-To: <365107@nixpkgs.nixlore.dev>
References: <365107@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/365107#pullrequestreview-2503879138
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

- Hasn't the `vendorHash` changed ?
- Could you replace `tests.testVersion` with:
```nix
nativeCheckInputs = [
  versionCheckHook
];
versionCheckProgramArg = [ "--version" ];
doInstallCheck = true;
```

It runs at build time and is thus more robus.
