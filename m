From: "misumisumi" <misumisumi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/18] xppen: init package with nixos module
Date: Mon, 05 Feb 2024 10:05:13 +0000
Message-ID: <285660.c1926620576@nixpkgs.nixlore.dev>
In-Reply-To: <285660@nixpkgs.nixlore.dev>
References: <285660@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/285660#issuecomment-1926620576
X-GitHub-Login: misumisumi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Qt issue resolved
However, the `/usr/lib` problem is still not resolved.
Fails with below error
![image](https://github.com/NixOS/nixpkgs/assets/24451978/3cb66f9a-cc0a-41cb-aeed-7a6a2004f4cc)

Rewrite the installation phase as below

```nix
    installPhase = ''
      runHook preInstall
      mkdir -p $out/bin $out/share
      cp -r App/usr/lib/pentablet/. $out/bin
      rm $out/bin/PenTablet.sh
      cp -r App/usr/share/. $out/share
      rm -r $out/bin/lib
      cp -r App/lib $out/lib
      sed -i 's#usr/lib/pentablet#var/lib/xppenconf#g' $out/bin/PenTablet    # Add
      runHook postInstall
    '';
```

I also think it is better to add the following to nixosModules

```nix
system.activationScripts.xp-pentablet-config.text = ''
       install -m 755 -d "/var/lib/xppenconf/conf/xppen"
       find ${pkgs.xp-pentablet}/usr/lib/pentablet/conf -type f | while read -r file; do
         if [ ! -f ${dataDir}/conf/$(basename ''${file}) ]; then
           install -m 666 "''${file}" "${dataDir}/conf/xppen/$(basename ''${file})"
         fi
       done
     '';
```

This is an activationScript that creates `/var/lib/xppenconf` and copies it if there is no config.
