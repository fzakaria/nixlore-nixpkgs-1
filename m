From: "MyLittlePolygon" <MyLittlePolygon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Kde Partition Manager has entire window disabled
Date: Thu, 15 Jan 2026 17:48:32 +0000
Message-ID: <273659.c3756127326@nixpkgs.nixlore.dev>
In-Reply-To: <273659@nixpkgs.nixlore.dev>
References: <273659@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/273659#issuecomment-3756127326
X-GitHub-Login: MyLittlePolygon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Screenshot: ![Screenshot_20240602_193422](https://github.com/NixOS/nixpkgs/assets/92328005/ced04ddc-452a-4a07-b2cc-c7379cc31b38)

This also happened with me just now, because I installed it under the  **users** where by default KDE Kate are:

```
  users.users.tallgeese = {
    isNormalUser = true;
    description = "Tallgeese";
    extraGroups = [ "networkmanager" "wheel" ];
    packages = with pkgs; [
      kdePackages.kate
    #  thunderbird
    ];
  };
```
But when I installed it under the **environment.systemPackages** I got it working just fine 😃 
```
  environment.systemPackages = with pkgs; [
    kdePackages.partitionmanager
  ];
```
