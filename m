From: "Scrumplex" <Scrumplex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] [Backport release-24.05] traefik: 3.0.4 -> 3.1.2, fix CVE-2024-45410
Date: Sat, 28 Sep 2024 10:38:20 +0000
Message-ID: <344222.c2380598042@nixpkgs.nixlore.dev>
In-Reply-To: <344222@nixpkgs.nixlore.dev>
References: <344222@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/344222#issuecomment-2380598042
X-GitHub-Login: Scrumplex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have create a Flake that tests the vulnerability in Traefik for current nixos-unstable, current nixos-24.05 and this PR's branch. nixos-unstable and this PR succeed, while current nixos-24.05 fails.

Try it out yourself:

https://codeberg.org/Scrumplex/Traefik-CVE-2024-45410-Test

```nix
nix flake check --verbose --keep-going git+https://codeberg.org/Scrumplex/Traefik-CVE-2024-45410-Test
```

I was thinking about contributing this test to Nixpkgs, too, but I think upstream already has tests to ensure this doesn't regress.
