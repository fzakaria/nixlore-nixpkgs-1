From: "archevel" <archevel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: jetbrains.jdk
Date: Tue, 15 Jul 2025 14:00:46 +0000
Message-ID: <425328.c3073728060@nixpkgs.nixlore.dev>
In-Reply-To: <425328@nixpkgs.nixlore.dev>
References: <425328@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/425328#issuecomment-3073728060
X-GitHub-Login: archevel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I also ran into this issue when updating jetbrains.rider. I managed to work around it with an override:

```
{ config, pkgs, lib, ... }:

let
  
  myAlternateRiderJdk = pkgs.jdk;

  riderOverridden = pkgs.jetbrains.rider.override {
    jdk = myAlternateRiderJdk;
  };
in
{
  # ... my other config
  environment.systemPackages = with pkgs; [
    riderOverridden 
  ];
}
```

Probably some more elegant way to structure that :) But in case it helps someone get unstuck!
