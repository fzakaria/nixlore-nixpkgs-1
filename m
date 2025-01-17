From: "Freed-Wu" <Freed-Wu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: typst: datetime.today() always return 1980-01-01
Date: Fri, 17 Jan 2025 04:12:59 +0000
Message-ID: <374125.c2597397794@nixpkgs.nixlore.dev>
In-Reply-To: <374125@nixpkgs.nixlore.dev>
References: <374125@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/374125#issuecomment-2597397794
X-GitHub-Login: Freed-Wu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```nix
{ pkgs ? import <nixpkgs> { } }:

with pkgs;
mkShell {
  name = "";
  buildInputs = [
    typst
  ];
  shellHook = ''
    unset SOURCE_DATE_EPOCH
  '';
}
```
This can solve problem.
