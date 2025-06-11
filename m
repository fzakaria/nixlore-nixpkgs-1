From: "acuteaangle" <acuteaangle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qr-backup: init at 1.1.4
Date: Wed, 11 Jun 2025 19:08:47 +0000
Message-ID: <392426.rc2140887301@nixpkgs.nixlore.dev>
In-Reply-To: <392426.rc2139278468@nixpkgs.nixlore.dev>
References: <392426@nixpkgs.nixlore.dev> <392426.rc2139278468@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/392426#discussion_r2140887301
X-GitHub-Login: acuteaangle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/qr/qr-backup/package.nix b/pkgs/by-name/qr/qr-backup/package.nix
> @@ -0,0 +1,98 @@
> [...]
> +  installCheckPhase = ''
> +    runHook preInstallCheck
> +    substituteInPlace tests/test.py \
> +      --replace-fail '"python3", "qr-backup"' "'$out/bin/qr-backup'"
> +    export GNUPGHOME="$(mktemp -d)"
> +    make test-fast
> +    runHook postInstallCheck
> +  '';

Strange; regardless of whether I set this to `checkPhase` or `installCheckPhase`, it still runs inside `installCheckPhase`. However, `versionCheckPhase` never runs unless `runHook preInstallCheck` is run explicitly.

Changing `installCheckPhase` to `checkPhase` and `runHook {pre,post}InstallCheck` to `runHook {pre,post}Check` causes `versionCheckHook` to never run.

Output with `checkPhase` and `runHook {pre,post}Check`
```
[...]
wrapping `/nix/store/ips7xv8qlsfx7lhl6slyn1sj20r4mz33-qr-backup-1.1.4/bin/qr-backup'...                                                                                                                          
Executing pythonRemoveTestsDir                                                                                                                                                                                   
Finished executing pythonRemoveTestsDir                                                                                                                                                                          
Running phase: installCheckPhase                                                                                                                                                                                 
python3 tests/test.py --fast                                                                                                                                                                                     
correct-restore --page 2s                                                                                                                                                                                        
[...]                                                                                                                                                                       
correct-restore 50K random 39s                                                                                                                                                                                   
0 failures                                                                                                                                                                                                       
installCheckPhase completed in 52 seconds                                                                                                                                                                        
Running phase: pythonCatchConflictsPhase                                                                                                                                                                         
Running phase: pythonRemoveBinBytecodePhase                                                                                                                                                                      
Running phase: pythonImportsCheckPhase                                                                                                                                                                           
Executing pythonImportsCheckPhase                                                                                                                                                                                
/nix/store/ips7xv8qlsfx7lhl6slyn1sj20r4mz33-qr-backup-1.1.4
```
Output with `installCheckPhase` and `runHook {pre,post}InstallCheck`
```
[...]
wrapping `/nix/store/m9l8hysi4h20ch0q1pyihzx5idma1z6g-qr-backup-1.1.4/bin/qr-backup'...
Executing pythonRemoveTestsDir
Finished executing pythonRemoveTestsDir
Running phase: installCheckPhase
Executing versionCheckPhase
Successfully managed to find version 1.1.4 in the output of the command /nix/store/m9l8hysi4h20ch0q1pyihzx5idma1z6g-qr-backup-1.1.4/bin/qr-backup --version
qr-backup v1.1.4
Finished versionCheckPhase
python3 tests/test.py --fast
correct-restore --page 2s
[...]
correct-restore 50K random 39s
0 failures
installCheckPhase completed in 53 seconds
Running phase: pythonCatchConflictsPhase
Running phase: pythonRemoveBinBytecodePhase
Running phase: pythonImportsCheckPhase
Executing pythonImportsCheckPhase
/nix/store/m9l8hysi4h20ch0q1pyihzx5idma1z6g-qr-backup-1.1.4
```
I have determined that it is `runHook preInstallCheck`. `checkPhase` containing `runHook preInstallCheck` and `runHook postCheck` runs `versionCheckPhase`.

~~I’m not sure what the least-janky solution is here.~~
~~- leave it as `installCheckPhase`, since it’s seemingly equivalent for `buildPythonApplication`?~~
~~- run versionCheckHook manually?~~
~~- run the `preInstallCheck` hook inside `checkPhase`?~~

---

I believe I’ve found the cause:
https://github.com/NixOS/nixpkgs/blob/3fa008da69980bd61324ad9e3a825022f0b736f1/pkgs/development/interpreters/python/python2/mk-python-derivation.nix#L254-L258

If `checkPhase` is defined, it replaces `installCheckPhase`, which means `preInstallCheck` never runs, so `versionCheckHook` never runs.

I think leaving this as `installCheckPhase` makes sense here.

(also weird: changing `nativeCheckInputs` to `nativeInstallCheckInputs` causes an error)
