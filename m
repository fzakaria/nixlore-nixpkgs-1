From: "n8henrie" <n8henrie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] single-file-cli: init at 1.1.49
Date: Tue, 06 Feb 2024 22:33:05 +0000
Message-ID: <283878.c1930882338@nixpkgs.nixlore.dev>
In-Reply-To: <283878@nixpkgs.nixlore.dev>
References: <283878@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/283878#issuecomment-1930882338
X-GitHub-Login: n8henrie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sorry for the long response time, thank you again for your time and for testing.

Seems to work for me on both aarch64-linux as well as x86_64-linux.
```console
$ nix-info -m
 - system: `"aarch64-linux"`
 - host os: `Linux 6.1.21, NixOS, 23.11 (Tapir), 23.11.20240202.c3e9c0b`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.19.3`
 - nixpkgs: `/nix/store/7d0pfg1fjznlj4v2wfjl6501asac5qmy-source`
$ nix shell \
    github:n8henrie/nixpkgs/init_single_file_cli#single-file-cli \
    nixpkgs#chromium \
    -c single-file --browser-executable-path=chromium-browser https://n8henrie.com
$ echo $?
0
$ head n8henrie.com\ \(2_6_2024\ 3_32_01\ PM\).html 
<!DOCTYPE html> <html class="wf-opensans-n6-active wf-opensans-n3-active wf-arvo-n7-active wf-arvo-i4-active wf-arvo-n4-active wf-inconsolata-n4-active wf-opensans-i6-active wf-opensans-i3-active wf-active"><!--
 Page saved with SingleFile 
 url: https://n8henrie.com 
 saved date: Tue Feb 06 2024 15:32:01 GMT-0700 (Mountain Standard Time)
--><head><meta charset="utf-8">
  
  <meta http-equiv="X-UA-Compatible" content="IE=edge">
  <meta name="viewport" content="width=device-width, initial-scale=1">

  <meta name="google-site-verification" content="lOgYEDSRH_etu9NWHYa82k8iJKsCS-zMBXUeGNVyZSA">
```
```console
$ nix-info -m
 - system: `"x86_64-linux"`
 - host os: `Linux 6.6.11, NixOS, 23.11 (Tapir), 23.11.20240204.2b41125`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.19.3`
 - channels(root): `""`
 - nixpkgs: `/nix/store/hnr3ckhy6f9qxrwli0mj3vq2rpcaryg7-source`
$ nix shell \
    github:n8henrie/nixpkgs/init_single_file_cli#single-file-cli \
    nixpkgs#chromium \
    -c single-file --browser-executable-path=chromium-browser https://n8henrie.com
$ echo $?
0
$ head n8henrie.com\ \(2_6_2024\ 3_30_29\ PM\).html 
<!DOCTYPE html> <html class="wf-arvo-i4-active wf-arvo-n7-active wf-inconsolata-n4-active wf-arvo-n4-active wf-opensans-i3-active wf-opensans-i6-active wf-opensans-n6-active wf-opensans-n3-active wf-active"><!--
 Page saved with SingleFile 
 url: https://n8henrie.com 
 saved date: Tue Feb 06 2024 15:30:29 GMT-0700 (Mountain Standard Time)
--><head><meta charset="utf-8">
  
  <meta http-equiv="X-UA-Compatible" content="IE=edge">
  <meta name="viewport" content="width=device-width, initial-scale=1">

  <meta name="google-site-verification" content="lOgYEDSRH_etu9NWHYa82k8iJKsCS-zMBXUeGNVyZSA">
```
