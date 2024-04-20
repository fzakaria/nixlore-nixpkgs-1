From: "MarkRijckenberg" <MarkRijckenberg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: steamwebhelper crashloops due to reading /run/current-system/sw/lib/libbeidpkcs11.so from ~/.pki/nssdb/pkcs11.txt on NixOS 24.05.20240323.44d0940 (Uakari) x86_64
Date: Sat, 20 Apr 2024 10:39:17 +0000
Message-ID: <298662.c2067634035@nixpkgs.nixlore.dev>
In-Reply-To: <298662@nixpkgs.nixlore.dev>
References: <298662@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/298662#issuecomment-2067634035
X-GitHub-Login: MarkRijckenberg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have written following ugly hack and added it as package to `environment.systemPackages`  
I would prefer to have a more elegant solution, but beggars can't be choosers....
Apparently steamwebhelper crashloops by reading "library=/run/current-system/sw/lib/libbeidpkcs11.so" from  ~/.pki/nssdb/pkcs11.txt
steamwebhelper should not be reading from ~/.pki/nssdb/ !
After deleting ~/.pki/nssdb/pkcs11.txt  , steam launches fine.

```nix
(pkgs.writeShellScriptBin "eid-card-reader-activation-script" ''
      # See https://nixos.wiki/wiki/Web_eID
      # kill all open browsers:
      killall brave
      killall chromium
      killall firefox
      killall .firefox-wrapped
      # Following step PREVENTS crashloop of steam/steamwebhelper client:
      rm -rf ~/.pki # delete NSSDB in case it is corrupted by previous operations
      # Enable use of Belgian eid card reader in Chromium:
      eid-nssdb add # this step CAUSES crashloop of steam/steamwebhelper client
      eid-viewer
      echo "retest eid card reader on www.cm.be using brave or chromium web browser"
      brave www.cm.be
      # Following step PREVENTS crashloop of steam/steamwebhelper client:
      rm -rf ~/.pki # delete NSSDB in case it is corrupted by previous operations
      # Launch steam and make sure steamwebhelper does not crashloop anymore:
      steam
    '')
```
