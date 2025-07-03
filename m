From: "Gigahawk" <Gigahawk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zcool-qingke-huangyou: init at 1.000
Date: Thu, 03 Jul 2025 19:06:50 +0000
Message-ID: <422006.rc2183585542@nixpkgs.nixlore.dev>
In-Reply-To: <422006.rc2182229183@nixpkgs.nixlore.dev>
References: <422006@nixpkgs.nixlore.dev> <422006.rc2182229183@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/422006#discussion_r2183585542
X-GitHub-Login: Gigahawk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/zc/zcool-qingke-huangyou/package.nix b/pkgs/by-name/zc/zcool-qingke-huangyou/package.nix
> @@ -0,0 +1,35 @@
> [...]
> +  stdenvNoCC,
> +  fetchFromGitHub,
> +  unzip,
> +}:
> +
> +stdenvNoCC.mkDerivation (finalAttrs: {
> +  pname = "zcool-qingke-huangyou";
> +  version = "1.000";

It's stored in the metadata of the file, the Windows font installer thing displays it:
![image](https://github.com/user-attachments/assets/4e125ea6-8d2c-47ee-8c40-5b058134abbc)

You can also parse it out with `ttx`
```
$ ttx -t name -o - ZCOOLQingKeHuangYou-Regular.ttf
Dumping "ZCOOLQingKeHuangYou-Regular.ttf" to "<stdout>"...
<?xml version="1.0" encoding="UTF-8"?>
<ttFont sfntVersion="\x00\x01\x00\x00" ttLibVersion="4.56">

Dumping 'name' table...
  <name>
    <namerecord nameID="0" platformID="1" platEncID="0" langID="0x0" unicode="True">
      Copyright 2018 The ZCOOL QingKe HuangYou Project Authors (https://www.github.com/googlefonts/zcool-qingke-huangyou)
    </namerecord>
    <namerecord nameID="1" platformID="1" platEncID="0" langID="0x0" unicode="True">
      ZCOOL QingKe HuangYou
    </namerecord>
    <namerecord nameID="2" platformID="1" platEncID="0" langID="0x0" unicode="True">
      Regular
    </namerecord>
    <namerecord nameID="3" platformID="1" platEncID="0" langID="0x0" unicode="True">
      1.000;WYUE;ZCOOLQingKeHuangYou-Regular
    </namerecord>
    <namerecord nameID="4" platformID="1" platEncID="0" langID="0x0" unicode="True">
      ZCOOL QingKe HuangYou Regular
    </namerecord>
    <namerecord nameID="5" platformID="1" platEncID="0" langID="0x0" unicode="True">
      Version 1.000
    </namerecord>
...
```
