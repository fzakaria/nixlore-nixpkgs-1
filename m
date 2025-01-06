From: "bratorange" <bratorange@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: conduwuit is missing config option
Date: Mon, 06 Jan 2025 13:29:33 +0000
Message-ID: <371410.c2573114245@nixpkgs.nixlore.dev>
In-Reply-To: <371410@nixpkgs.nixlore.dev>
References: <371410@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/371410#issuecomment-2573114245
X-GitHub-Login: bratorange
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Alright thanks. I already wrote an overwrite but am struggling with the cargoHash.
```
 conduwuit_overwrite = pkgs.conduwuit.overrideAttrs (finalAttrs: previousAttrs: rec {
      version = "0.5.0-rc2";
      src = pkgs.fetchFromGitHub {
        owner = "girlbossceo";
        repo = "conduwuit";
        rev = "v${version}";
        hash = "sha256-xnwqhU3yOIyWRrD/Pq3jmUHoNZSY8Ms9h8OTsZVYQ1g=";
      };
      cargoSha256 = "";
    });
```
