From: "Daru-san" <Daru-san@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] elia: init at 1.9.0
Date: Tue, 09 Jul 2024 15:53:29 +0000
Message-ID: <317782.c2218072168@nixpkgs.nixlore.dev>
In-Reply-To: <317782@nixpkgs.nixlore.dev>
References: <317782@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/317782#issuecomment-2218072168
X-GitHub-Login: Daru-san
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think it might also be helpful to temporarily pin the textual dependency to the version supported upstream until it has been updated
 
```nix
...
  dependencies = [("other deps")]
    ++ [
    # Pin until upstream updates this dependency
      (python3.pkgs.textual.overrideAttrs (finalAttrs: {
        version = "0.62.0";
        src = fetchFromGitHub {
          owner = "Textualize";
          repo = "textual";
          rev = "v${finalAttrs.version}";
          hash = "sha256-3zMA2gZMvXTDOPVyMf/i4onumkHL85om1rvfnBN4VEE=";
        };
      }))
    ];
...
```
