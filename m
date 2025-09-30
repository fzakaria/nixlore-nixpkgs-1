From: "Versette" <Versette@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: rider: Couldn't find a valid ICU package installed on the system
Date: Tue, 30 Sep 2025 06:02:01 +0000
Message-ID: <404880.c3350097814@nixpkgs.nixlore.dev>
In-Reply-To: <404880@nixpkgs.nixlore.dev>
References: <404880@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/404880#issuecomment-3350097814
X-GitHub-Login: Versette
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I found a fix.

configuration.nix:
```nix
  programs.nix-ld.enable = true;
  programs.nix-ld.libraries = with pkgs; [
    icu
  ];
```
