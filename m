From: "getreu" <getreu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Can not sign with package `qdigidoc` and eID card
Date: Tue, 08 Oct 2024 12:36:25 +0000
Message-ID: <334397.c2399727627@nixpkgs.nixlore.dev>
In-Reply-To: <334397@nixpkgs.nixlore.dev>
References: <334397@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/334397#issuecomment-2399727627
X-GitHub-Login: getreu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I followed your instructions hereabove [in your comment](https://github.com/NixOS/nixpkgs/issues/334397#issuecomment-2399369129). Same error, but maybe this helps: 

```
Failed to sign container. Please check the access to signing services and network settings.
Details:
ASiC_E.cpp:371 Failed to sign container.
Connect.cpp:152 Failed to create ssl connection with host: 'eid-dd.ria.ee:443'
SSL routines:0 error:0A000086:SSL routines::certificate verify failed
```



```
./qdigidoc4
Failed to parse public key
QObject: Cannot create children for a parent that is in a different thread.
(Parent is QSigner(0x2156990), parent's thread is QThread(0x1f0fed0), current thread is QSigner(0x2156990)
"3BDB96..."
Loading: "opensc-pkcs11.so"
2024-10-08T12:27:28Z I [X509CertStore.cpp:63] - Loaded 0 certificates into TSL certificate store.
TSL loading finished
"OpenSC Project                   (2.20)" 
 "OpenSC smartcard framework       (0.25)" 
 Flags: 0
qdigidoc4.QSmartCard: Polling
qdigidoc4.QSmartCard: Read "Alcor Micro AU9540 00 00"
qdigidoc4.QSmartCard: Read card "EC1325287" info
"3BDB96..."
qdigidoc4.QSmartCard: Polling
qdigidoc4.QSmartCard: Read "Alcor Micro AU9540 00 00"
qdigidoc4.QSmartCard: Read card "EC1325287" info
"3BDB96..."
"3BDB96..."
```

My config:

```nix
  packages = with pkgs; [
      qdigidoc       # Digidoc
      web-eid-app    # Signing in browswer
      p11-kit        # Signing in browswer
      opensc         # Signing in browswer
     ...
]

  # Digidoc
  services.pcscd.enable = true;
  # Authentification
  environment.etc."pkcs11/modules/opensc-pkcs11".text = ''
    module: ${pkgs.opensc}/lib/opensc-pkcs11.so
  '';
```
