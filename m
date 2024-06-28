From: "relief-melone" <relief-melone@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Logseq won't install anymore with electron 28
Date: Fri, 28 Jun 2024 18:56:17 +0000
Message-ID: <321540.c2197466070@nixpkgs.nixlore.dev>
In-Reply-To: <321540@nixpkgs.nixlore.dev>
References: <321540@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/321540#issuecomment-2197466070
X-GitHub-Login: relief-melone
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'd never say never but the config hasn't changed in ages and worked well with when electron 27.x was still in use.  So this is basically the whole file

```nix
{ pkgs, vars, ...}:
{
  users.users.${vars.main_user} = {

    packages = with pkgs; [
      #...
      logseq
      #...
    ];
  };

  nixpkgs.config.permittedInsecurePackages = [ 
    "electron-28.3.3"
  ];
}

```
