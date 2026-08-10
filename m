From: "magistau" <magistau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] srcOnly: make the `-source` suffix optional
Date: Mon, 10 Aug 2026 01:40:12 +0000
Message-ID: <333900.c5234993481@nixpkgs.nixlore.dev>
In-Reply-To: <333900@nixpkgs.nixlore.dev>
References: <333900@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/333900#issuecomment-5234993481
X-GitHub-Login: magistau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@philiptaron that's fine if you call `srcOnly` on a derivation, but not if you want to use it as a trivial builder. Compare:
```nix
srcOnly {
  name = "…";
  src = …;
  patches = […];
  sourceSuffix = false;
}
```
versus
```nix
(srcOnly {
  src = …;
  patches = […];
}).overrideAttrs {
  name = "…";
}
```
