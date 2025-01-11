From: "juergjue" <juergjue@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Nextcloud-Client did not start: Detected locale "C" with character encoding "ANSI_X3.4-1968", which is not UTF-8.
Date: Sat, 11 Jan 2025 21:26:43 +0000
Message-ID: <368365.c2585446120@nixpkgs.nixlore.dev>
In-Reply-To: <368365@nixpkgs.nixlore.dev>
References: <368365@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/368365#issuecomment-2585446120
X-GitHub-Login: juergjue
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thank you! You are right, I haven't observed nextcloud being running!

Now I have added this wrapper to my home-manager home.nix file:
Mesa because my system is AMD Ryzen

```
let
  nixGL = import (builtins.fetchTarball {
    url = "https://github.com/nix-community/nixGL/archive/main.tar.gz";
  }) {};

  nixGLWrapper = pkgs.writeShellScriptBin "nextcloud" ''
    #!/bin/sh
    exec ${nixGL.nixGLMesa}/bin/nixGLMesa ${pkgs.nextcloud-client}/bin/nextcloud "$@"
  '';
in
...
...
...
...
```


And this for my packages:
```
home.packages = with pkgs; [
     .....
     .....
      nixGLWrapper
      nixGL.nixGLMesa
     .....
     .....   
  ];


```
