From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stdenv: Add CPE fields to meta
Date: Sat, 30 Aug 2025 07:01:18 +0000
Message-ID: <409797.c3239015350@nixpkgs.nixlore.dev>
In-Reply-To: <409797@nixpkgs.nixlore.dev>
References: <409797@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/409797#issuecomment-3239015350
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I believe that nix-env dislikes when meta contains `null` values (possibly nested in deeper attributes).  The state of the PR right now:
```
nix-repl> :p a4.meta.identifiers
{
  cpe = null;
  cpeParts = {
    edition = "*";
    language = "*";
    other = "*";
    part = "a";
    product = "a4";
    sw_edition = "*";
    target_hw = "*";
    target_sw = "*";
    update = null;
    vendor = null;
    version = null;
  };
  possibleCPEs = [ ];
  v1 = {
    cpe = null;
    cpeParts = «repeated»;
    possibleCPEs = [ ];
  };
}
```
