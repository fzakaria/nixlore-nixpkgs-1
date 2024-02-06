From: "n8henrie" <n8henrie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] single-file-cli: init at 1.1.49
Date: Tue, 06 Feb 2024 22:51:02 +0000
Message-ID: <283878.c1930902602@nixpkgs.nixlore.dev>
In-Reply-To: <283878@nixpkgs.nixlore.dev>
References: <283878@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/283878#issuecomment-1930902602
X-GitHub-Login: n8henrie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Also working on aarch64-darwin, though I think geckodriver may be the only browser that builds on darwin:
```console
$ nix-info -m
 - system: `"aarch64-darwin"`
 - host os: `Darwin 23.2.0, macOS 14.2.1`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.19.2`
 - channels(n8henrie): `""`
 - channels(root): `""`
 - nixpkgs: `/nix/store/64npyyxn3bb6cxciz12yigldfc2p9fh1-source`
$ nix shell \
    github:n8henrie/nixpkgs/init_single_file_cli#single-file-cli \
    nixpkgs#geckodriver \
    -c single-file \
        --back-end=webdriver-gecko \
        --browser-executable-path=geckodriver \
        https://n8henrie.com
$ echo $?
0
$ head n8henrie.com\ \(2_6_2024\ 3_48_21\ PM\).html
<!DOCTYPE html> <html class="wf-opensans-n6-active wf-opensans-n3-active wf-opensans-i6-active wf-arvo-i4-active wf-arvo-n4-active wf-arvo-n7-active wf-inconsolata-n4-active wf-opensans-i3-active wf-active"><!--
 Page saved with SingleFile
 url: https://n8henrie.com
 saved date: Tue Feb 06 2024 15:48:21 GMT-0700 (Mountain Standard Time)
--><head><meta charset="utf-8">

  <meta http-equiv="X-UA-Compatible" content="IE=edge">
  <meta name="viewport" content="width=device-width, initial-scale=1">

  <meta name="google-site-verification" content="lOgYEDSRH_etu9NWHYa82k8iJKsCS-zMBXUeGNVyZSA">
```
