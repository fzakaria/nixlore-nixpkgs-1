From: "DamienCassou" <DamienCassou@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: copilot-language-server-fhs: Can't build on darwin
Date: Fri, 27 Jun 2025 07:47:09 +0000
Message-ID: <408666.c3012063402@nixpkgs.nixlore.dev>
In-Reply-To: <408666@nixpkgs.nixlore.dev>
References: <408666@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/408666#issuecomment-3012063402
X-GitHub-Login: DamienCassou
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This looks like a success @arunoruto:

```
$ nix build --accept-flake-config github:arunoruto/flake#copilot-language-server-js -L
source> 
source> trying https://github.com/github/copilot-language-server-release/releases/download/1.338.0/copilot-language-server-js-1.338.0.zip
source>   % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
source>                                  Dload  Upload   Total   Spent    Left  Speed
source>   0     0    0     0    0     0      0      0 --:--:-- --:--:-- --:--:--     0
source> 100 19.8M  100 19.8M    0     0  3273k      0  0:00:06  0:00:06 --:--:-- 3987k
source> unpacking source archive /private/tmp/nix-build-source.drv-0/copilot-language-server-js-1.338.0.zip
copilot-language-server> Running phase: unpackPhase
copilot-language-server> unpacking source archive /nix/store/bxfa7fai9ypq2734jqr8188yqmw12ajw-source
copilot-language-server> source root is source
copilot-language-server> Running phase: patchPhase
copilot-language-server> Running phase: updateAutotoolsGnuConfigScriptsPhase
copilot-language-server> Running phase: configurePhase
copilot-language-server> no configure script, doing nothing
copilot-language-server> Running phase: buildPhase
copilot-language-server> no Makefile or custom buildPhase, doing nothing
copilot-language-server> Running phase: installPhase
copilot-language-server> Running phase: fixupPhase
copilot-language-server> checking for references to /private/tmp/nix-build-copilot-language-server-1.338.0.drv-0/ in /nix/store/d1077pwv3x3zbfnq7amav113rx7ljz9c-copilot-language-server-1.338.0...
copilot-language-server> /nix/store/cwvwai4ni9hmzaqvnvf1i5pvjh1hj36c-audit-tmpdir.sh: line 21: patchelf: command not found
copilot-language-server> /nix/store/cwvwai4ni9hmzaqvnvf1i5pvjh1hj36c-audit-tmpdir.sh: line 21: patchelf: command not found
copilot-language-server> /nix/store/cwvwai4ni9hmzaqvnvf1i5pvjh1hj36c-audit-tmpdir.sh: line 21: patchelf: command not found
copilot-language-server> /nix/store/cwvwai4ni9hmzaqvnvf1i5pvjh1hj36c-audit-tmpdir.sh: line 21: patchelf: command not found
copilot-language-server> /nix/store/cwvwai4ni9hmzaqvnvf1i5pvjh1hj36c-audit-tmpdir.sh: line 21: patchelf: command not found
copilot-language-server> /nix/store/cwvwai4ni9hmzaqvnvf1i5pvjh1hj36c-audit-tmpdir.sh: line 21: patchelf: command not found
copilot-language-server> patching script interpreter paths in /nix/store/d1077pwv3x3zbfnq7amav113rx7ljz9c-copilot-language-server-1.338.0
copilot-language-server> /nix/store/d1077pwv3x3zbfnq7amav113rx7ljz9c-copilot-language-server-1.338.0/lib/copilot-language-server/language-server.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/abxz7wpw5kwaijzzmf8rl4ga981vk8pc-nodejs-22.16.0/bin/node"

$ nix run --accept-flake-config github:arunoruto/flake#copilot-language-server-js -- --version
1.338.0
```
