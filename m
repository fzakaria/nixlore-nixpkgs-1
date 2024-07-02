From: "felbinger" <felbinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: ethr
Date: Tue, 02 Jul 2024 09:03:04 +0000
Message-ID: <323873.c2202399174@nixpkgs.nixlore.dev>
In-Reply-To: <323873@nixpkgs.nixlore.dev>
References: <323873@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/323873#issuecomment-2202399174
X-GitHub-Login: felbinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Well, that was quick. @juliusrickert, until a pr is opened, approved, merged and possibly backported to 24.05, you can use the Nix derivation above and import it like this, for example:
```nix
{ pkgs
, ...
}: {
  environment.systemPackages = with pkgs; [
    (callPackage ./ethr.nix {})
  ];
}
```
