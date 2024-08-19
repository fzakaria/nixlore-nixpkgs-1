From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Direct firmware load for mediatek/BT_RAM_CODE_MT7961_1a_2_hdr.bin failed with error -2
Date: Mon, 19 Aug 2024 06:34:04 +0000
Message-ID: <315103.c2295770996@nixpkgs.nixlore.dev>
In-Reply-To: <315103@nixpkgs.nixlore.dev>
References: <315103@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/315103#issuecomment-2295770996
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Either use an old Nixpkgs commit, manually edit kernels-org.json, or call `buildLinux` in your config:

```nix
boot.kernelPackages = with pkgs; linuxPackagesFor (buildLinux {
  version = "6.9.2";

  src = fetchurl {
    url = "https://cdn.kernel.org/pub/linux/kernel/v6.x/linux-6.9.2.tar.xz";
    hash = "sha256-1Gxb3yxZYcwqTe3v4ENNRWhl6V5KfNn5P/8FT5CQ5fk=";
  };
});
```
