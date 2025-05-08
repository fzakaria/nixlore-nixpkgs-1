From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Fixing `.override` interface stability
Date: Thu, 08 May 2025 13:48:38 +0000
Message-ID: <404946.c2863138125@nixpkgs.nixlore.dev>
In-Reply-To: <404946@nixpkgs.nixlore.dev>
References: <404946@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/404946#issuecomment-2863138125
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I managed to replace a `python312Packages` scope with a `python313Packages` scope with this cursed invocation
```nix
termdown.override (lib.intersectAttrs termdown.override.__functionArgs python313Packages)
```
which I then realized turns out to be equivalent to 
```nix
python313Packages.callPackage termdown.override {}
```
TIL

Preferably however `callPackage` would also expose the raw underlying package blueprint/lambda, which I know others have expressed interest in.

> P.S. Is there some prior discussion where this pattern was discussed and accepted as desirable?

Keeping track of consensus is not quite yet nixpkgs' strong suit. Python however has a [contributing guidelines](https://nixos.org/manual/nixpkgs/stable/#contributing-guidelines) section in the manual.
