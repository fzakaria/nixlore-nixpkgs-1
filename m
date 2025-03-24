From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stdenvNoCC: drop `extraBuildInputs` on Darwin
Date: Mon, 24 Mar 2025 12:14:02 +0000
Message-ID: <392695.c2747925364@nixpkgs.nixlore.dev>
In-Reply-To: <392695@nixpkgs.nixlore.dev>
References: <392695@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/392695#issuecomment-2747925364
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Dropping the backport label at @emilazy’s recommendation since we’re half-way through the stable cycle, and this is a breaking change. Users who need a no-CC dev shell should either use unstable or use the following override on stable (24.11).

```nix
mkShellNoCC = pkgs.mkShellNoCC.override {
  stdenv = pkgs.stdenvNoCC.override { extraBuildInputs = [ ]; };
};
```
