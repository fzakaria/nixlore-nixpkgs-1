From: "renesat" <renesat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] _1fps: init at 0.1.10
Date: Sun, 08 Sep 2024 10:29:37 +0000
Message-ID: <333281.c2336632069@nixpkgs.nixlore.dev>
In-Reply-To: <333281@nixpkgs.nixlore.dev>
References: <333281@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/333281#issuecomment-2336632069
X-GitHub-Login: renesat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The package name should be `_1fps` due to a limit of nix language:

But all work fine with this name `nix build .#1fps`. One problem. In nix we need to use quotes: `"1fps"`

The most inconvenient thing is that it won't work in constructions like this:
```nix
with pkgs; [
  "1fps"
];
```
and 
```nix
inherit "1fps";
```

But okay, let's do it this way now.
