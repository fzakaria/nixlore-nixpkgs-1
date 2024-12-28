From: "agh2342" <agh2342@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: initrd.systemd FIDO2 support broken
Date: Sat, 28 Dec 2024 16:36:26 +0000
Message-ID: <368856.c2564375859@nixpkgs.nixlore.dev>
In-Reply-To: <368856@nixpkgs.nixlore.dev>
References: <368856@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/368856#issuecomment-2564375859
X-GitHub-Login: agh2342
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

proposed fix is to enable the following by enabling `boot.initrd.luks.fido2Support` when on `initrd.systemd`.
```
  boot.initrd.services.udev.packages = [
    (pkgs.runCommand "udevFido2" {}
    ''
      mkdir -p $out/lib/udev/rules.d/
      cp ${pkgs.systemd}/lib/udev/rules.d/60-fido-id.rules $out/lib/udev/rules.d/60-fido-id.rules
    '')
  ];
  boot.initrd.systemd.storePaths = [
    "${pkgs.systemd}/lib/udev/fido_id"
  ];
```
