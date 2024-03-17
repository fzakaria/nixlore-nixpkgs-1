From: "njgte" <njgte@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: localectl list-locales has empty output
Date: Sun, 17 Mar 2024 20:34:12 +0000
Message-ID: <267101.c2002608801@nixpkgs.nixlore.dev>
In-Reply-To: <267101@nixpkgs.nixlore.dev>
References: <267101@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/267101#issuecomment-2002608801
X-GitHub-Login: njgte
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

  I have the same issue. My locale definition is: 
  
  ``` nixos
  i18n.supportedLocales = [ "en_US.UTF-8/UTF-8" "de_DE.UTF-8/UTF-8" ];
  i18n.defaultLocale = "en_US.UTF-8";
  i18n.extraLocaleSettings = {
    LANG = "en_US.UTF-8";
    LC_IDENTIFICATION = "en_US.UTF-8";

    LC_CTYPE = "de_DE.UTF-8";
    LC_NUMERIC = "de_DE.UTF-8";
    LC_TIME = "de_DE.UTF-8";
    LC_COLLATE = "de_DE.UTF-8";
    LC_NAME = "de_DE.UTF-8";
    LC_MONETARY = "de_DE.UTF-8";
    LC_PAPER = "de_DE.UTF-8";
    LC_ADDRESS = "de_DE.UTF-8";
    LC_TELEPHONE = "de_DE.UTF-8";
    LC_MEASUREMENT = "de_DE.UTF-8";
  ```
  
  My output of localectl: 
  
  ```shell
  $ localectl
System Locale: LANG=en_US.UTF-8
               LC_CTYPE=de_DE.UTF-8
               LC_NUMERIC=de_DE.UTF-8
               LC_TIME=de_DE.UTF-8
               LC_COLLATE=de_DE.UTF-8
               LC_MONETARY=de_DE.UTF-8
               LC_PAPER=de_DE.UTF-8
               LC_NAME=de_DE.UTF-8
               LC_ADDRESS=de_DE.UTF-8
               LC_TELEPHONE=de_DE.UTF-8
               LC_MEASUREMENT=de_DE.UTF-8
    VC Keymap: (unset)                   
   X11 Layout: de, vn
    X11 Model: pc104
  X11 Options: terminate:ctrl_alt_bksp
  ```
  
  My output of localectl list-locales is empty. 
  
  Info about my installation: 
  
  ```shell
 $ nix-info -m
 - system: `"x86_64-linux"`
 - host os: `Linux 6.1.82, NixOS, 23.11 (Tapir), 23.11.5408.8ac30a39abc5`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.1`
 - channels(njgte): `"nixos-23.05"`
 - channels(root): `"nixos-23.11"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
  ```
