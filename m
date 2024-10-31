From: "niklaskorz" <niklaskorz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zed-editor: 0.158.2 -> 0.159.5
Date: Thu, 31 Oct 2024 10:10:49 +0000
Message-ID: <352420.c2449494310@nixpkgs.nixlore.dev>
In-Reply-To: <352420@nixpkgs.nixlore.dev>
References: <352420@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/352420#issuecomment-2449494310
X-GitHub-Login: niklaskorz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Builds fine for me on aarch64-darwin:
```
$ nix-build -A zed-editor
...
building '/nix/store/4pc4264zadx6icf77vbivwq7x80cm9dw-cargo-vendor-dir.drv'...
building '/nix/store/s8lz04gfiqbghxlzvfh8m7wx26gnm7cm-zed-editor-0.159.5.drv'...
Using versionCheckHook
Running phase: unpackPhase
...
Running phase: patchPhase
...
Running phase: updateAutotoolsGnuConfigScriptsPhase
Running phase: configurePhase
Running phase: buildPhase
Executing cargoBuildHook
cargoBuildHook flags: -j 12 --target aarch64-apple-darwin --offline --profile release --features=gpui/runtime_shaders --package=zed --package=cli
...
Finished cargoBuildHook
buildPhase completed in 9 minutes 45 seconds
Running phase: checkPhase
Executing cargoCheckHook
cargoCheckHook flags: -j 12 --profile release --features=gpui/runtime_shaders --target aarch64-apple-darwin --offline -- --test-threads=12 --skip=zed::tests::test_window_edit_state_restoring_enabled
...
test result: ok(B. 21 passed; 0 failed; 0 ignored; 0 measured; 1 filtered out; finished in 0.68s

Finished cargoCheckHook
checkPhase completed in 6 minutes 40 seconds
Running phase: installPhase
...
Running phase: fixupPhase
...
Running phase: installCheckPhase
Executing versionCheckPhase
Successfully managed to find version 0.159.5 in the output of the command /nix/store/2xlb9rpz67k9zhyp7b89w7ccsy0amdys-zed-editor-0.159.5/bin/zeditor --version
Zed 0.159.5 – {{storeDir}}/Applications/Zed.app
Finished versionCheckPhase
no Makefile or custom installCheckPhase, doing nothing
/nix/store/2xlb9rpz67k9zhyp7b89w7ccsy0amdys-zed-editor-0.159.5
```
https://github.com/user-attachments/assets/8c2ce041-34fb-4746-86a4-66339ffb8c62
