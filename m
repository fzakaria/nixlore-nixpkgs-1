From: "tejing1" <tejing1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qmk: Add appdirs to propagatedBuildInputs
Date: Wed, 25 Jun 2025 01:10:14 +0000
Message-ID: <412129.r2955864812@nixpkgs.nixlore.dev>
In-Reply-To: <412129@nixpkgs.nixlore.dev>
References: <412129@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/412129#pullrequestreview-2955864812
X-GitHub-Login: tejing1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

This is about as simple as it can get. I can confirm using
```nix
qmk.overridePythonAttrs (old: {
  propagatedBuildInputs = old.propagatedBuildInputs or [] ++ [
    python3Packages.appdirs
  ];
})
```
fixes the problem for me. And it's hard to see how having an extra python module lying around would hurt anything for anyone who doesn't need it.

Reviewed-by: tejing1 <tejing1@users.noreply.github.com>
