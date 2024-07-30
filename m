From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Guake package not producing executables (`No module named 'distutils'`)
Date: Tue, 30 Jul 2024 02:17:41 +0000
Message-ID: <330913.c2257330187@nixpkgs.nixlore.dev>
In-Reply-To: <330913@nixpkgs.nixlore.dev>
References: <330913@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/330913#issuecomment-2257330187
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Seems like the cause is the below. Oddly the command fails but the build doesn't.
```
guake> writing byte-compilation script '/build/tmpf7gwsunn.py'
guake> /nix/store/z7xxy35k7620hs6fn6la5fg2lgklv72l-python3-3.12.4/bin/python3 /build/tmpf7gwsunn.py                        
guake> Traceback (most recent call last):                
guake>   File "/build/tmpf7gwsunn.py", line 1, in <module>
guake>     from distutils.util import byte_compile       
guake> ModuleNotFoundError: No module named 'distutils'
guake> error: command '/nix/store/z7xxy35k7620hs6fn6la5fg2lgklv72l-python3-3.12.4/bin/python3' failed with exit code 1     
guake> setup.py install failed, you may need to run "sudo git config --global --add safe.directory '*'"                    
guake> /nix/store/m101dg80ngyjdb02g6jwy80sr7kzj26g-bash-5.2p26/bin/bash: line 1: update-desktop-database: command not found
guake> Could not run update-desktop-database, are you root?
```
