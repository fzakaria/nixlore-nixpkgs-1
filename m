From: "tie" <tie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] modifypatch: init
Date: Tue, 10 Sep 2024 02:21:38 +0000
Message-ID: <340845.rc1751156472@nixpkgs.nixlore.dev>
In-Reply-To: <340845.patch.b1d2fca5311a@nixpkgs.nixlore.dev>
References: <340845@nixpkgs.nixlore.dev> <340845.patch.b1d2fca5311a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/340845#discussion_r1751156472
X-GitHub-Login: tie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mo/modifypatchscript/package.nix b/pkgs/by-name/mo/modifypatchscript/package.nix

Perhaps this can be a standalone program so that it’s easier to reuse outside of Nix evaluation context? E.g.
```nix
nativeBuildInputs = [ modifypatch ];
patchFile = …;
inherit
  relative
  stripLen
  …
  ;
postFetch = ''
  modifypatch --relative "$relative" --strip-len "$stripLen" … -- "$patchFile"
'';
```
instead of 
```nix
postFetch = ''
  ${modifypatchscript {
    inherit …;
  }}
'';
```

Since fetchpatch uses fetchurl, I think we should be able to use Python instead of Bash for the implementation.
