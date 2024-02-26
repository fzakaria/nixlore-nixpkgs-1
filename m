From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] Mesa: reword expression
Date: Mon, 26 Feb 2024 12:54:15 +0000
Message-ID: <286071.c1964081726@nixpkgs.nixlore.dev>
In-Reply-To: <286071@nixpkgs.nixlore.dev>
References: <286071@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/286071#issuecomment-1964081726
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I understand very few about the Nix evaluator and the dark magic around the Nix expressions from Nixpkgs codebase.
Here is the code for `mesonOption`:

```nix
mesonOption = feature: value:
  assert (lib.isString feature);
  assert (lib.isString value);
  "-D${feature}=${value}";
```

Maybe the assertions are evaluated even when they change nothing in the end.
