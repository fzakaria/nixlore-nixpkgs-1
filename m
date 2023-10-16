From: "PanicKk" <PanicKk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: JetBrains Rider: no usable version of libssl found
Date: Mon, 16 Oct 2023 12:53:55 +0000
Message-ID: <261408@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/261408
X-GitHub-Login: PanicKk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have a .NET Core 7 Background Service, but when I try to start it, I get "no usable libssl version found".

I tried with the latest version of openssl and with openssl_1_1, but no luck so far.

I also tried using a devShell, running Rider from the CLI within that shell, but that didn't work either:
```
devShells.x86_64-linux = 
    let
      pkgs = nixpkgs.legacyPackages.x86_64-linux;
    in {
      "dotnet_shell" = pkgs.mkShell {
        shellHook = ''
          LD_LIBRARY_PATH=${pkgs.openssl}/lib/
        '';
        packages = [ pkgs.openssl pkgs.openssl ];
      };
    };
```

It is worth to mention that the same configuration worked fine on another machine. I am using Flake and HM for my NixOS setup.

![image](https://github.com/NixOS/nixpkgs/assets/60987556/85c925d4-4af8-41ff-b21c-8776daec8542)
![image](https://github.com/NixOS/nixpkgs/assets/60987556/95d28629-5f6e-468d-b56e-0b70606719e6)

![image](https://github.com/NixOS/nixpkgs/assets/60987556/3c528c74-d504-4fba-888e-1866cf1f9bd4)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/261408
