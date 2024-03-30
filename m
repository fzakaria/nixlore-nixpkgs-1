From: "KubC08" <KubC08@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: The Nix package produces an invalid dev include directory
Date: Sat, 30 Mar 2024 15:09:03 +0000
Message-ID: <300092.c2028099479@nixpkgs.nixlore.dev>
In-Reply-To: <300092@nixpkgs.nixlore.dev>
References: <300092@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/300092#issuecomment-2028099479
X-GitHub-Login: KubC08
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Quick note, if anyone else is having an issue with this, here is a quick solution:
```nix
propagatedBuildInputs = [ nix ];

preBuild = ''
  # Temporary fix for nix compile error (https://github.com/NixOS/nixpkgs/issues/300092)
  export NIX_CFLAGS_COMPILE="$NIX_CFLAGS_COMPILE -isystem $propagatedBuildInputs/include/nix"
'';
```
