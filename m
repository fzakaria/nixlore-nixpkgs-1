From: "heisfer" <heisfer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] turbo: 2.4.2 -> 2.4.5-canary.4
Date: Sat, 15 Mar 2025 21:25:54 +0000
Message-ID: <389948.c2727006591@nixpkgs.nixlore.dev>
In-Reply-To: <389948@nixpkgs.nixlore.dev>
References: <389948@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/389948#issuecomment-2727006591
X-GitHub-Login: heisfer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Tested with code shown in the below and application builds and runs. 

```nix
{pkgs, ...}: let
  nixpkgs-modrinth-fix = pkgs.fetchFromGitHub {
    owner = "getchoo-contrib";
    repo = "nixpkgs";
    rev = "45a17797406d7fe86b56cb4f76058fd1193283a5";
    hash = "sha256-RAePo9CE6ZE4Z2yxDgCKvwcWQ35K7kSg10dcNucNL9k=";
  };

  system = pkgs.system;

  pr389948 = import nixpkgs-modrinth-fix {
    inherit system;
    config.allowUnfree = true;
  };
in {
  environment.systemPackages = [
     pr389948.modrinth-app
  ];
}
```
