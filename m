From: "bohanubis" <bohanubis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: add gpu support for glances
Date: Thu, 29 Feb 2024 15:20:40 +0000
Message-ID: <292130.c1971368866@nixpkgs.nixlore.dev>
In-Reply-To: <292130@nixpkgs.nixlore.dev>
References: <292130@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/292130#issuecomment-1971368866
X-GitHub-Login: bohanubis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

like I am using this overlay
```nix
{ pkgs, ... }:
let
myglances = pkgs.glances.overrideAttrs (old: {
      propagatedBuildInputs = (old.propagatedBuildInputs or []) ++ (with pkgs.python3Packages; [pygal py3nvml]);
    });
in
{
  environment = {
    systemPackages = with pkgs; [
      myglances
    ];
  };
}
```
and that actually makes `glances --export graph` work
so my problem here is making the gpu plugin work as well
basically I want glances --meangpu -d
to show me gpu stuff
or just checking the logs after glances -d
I don't wanna see this 
![image](https://github.com/NixOS/nixpkgs/assets/77834479/02135612-93ac-4d1c-ac2e-60e8dacd780b)
in .cache/glances/glances.log
