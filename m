From: "eljamm" <eljamm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] readest: 0.9.36 -> 0.9.38
Date: Tue, 29 Apr 2025 09:17:22 +0000
Message-ID: <401550.c2838055776@nixpkgs.nixlore.dev>
In-Reply-To: <401550@nixpkgs.nixlore.dev>
References: <401550@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/401550#issuecomment-2838055776
X-GitHub-Login: eljamm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> `NEXT_TELEMETRY_DISABLED`

Interesting. Guess we can [wrap the executable](https://nixos.org/manual/nixpkgs/unstable/#fun-makeWrapper) with the env var, or maybe set this:

```nix
  preBuild = ''
    ...
    pnpm exec next telemetry disable
    pnpm exec next telemetry status
  '';
```
