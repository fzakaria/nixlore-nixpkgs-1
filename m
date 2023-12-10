From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] mpvScripts: Add generic tests to all drvs
Date: Sun, 10 Dec 2023 01:58:59 +0000
Message-ID: <272088.c1848832378@nixpkgs.nixlore.dev>
In-Reply-To: <272088@nixpkgs.nixlore.dev>
References: <272088@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/272088#issuecomment-1848832378
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```bash
[nix-shell:/dev/shm/nixpkgs-review/pr-272088]$ nom-build nixpkgs/ -A mpvScripts.acompressor.passthru.tests
error: attribute 'tests' in selection path 'mpvScripts.acompressor.passthru.tests' not found
┏━ 1 Errors: 
┃ error: attribute 'tests' in selection path 'mpvScripts.acompressor.passthru.tests' not found
┣━━━                                                            
┗━ ∑︎ ⚠︎ Exited with 1 errors reported by nix at 02:58:35 after 0s

[nix-shell:/dev/shm/nixpkgs-review/pr-272088]$ nom-build nixpkgs/ -A mpvScripts.acompressor.tests
these 2 derivations will be built:
  /nix/store/8zwfhplgncayi9s684hndv3m16lapsxw-mpvScripts.acompressor.scriptName-is-valid.drv
  /nix/store/9zpfq8ynhff4h9w66af40r0pczjyswvd-mpvScripts.acompressor.single-main-in-script-dir.drv
mpvScripts.acompressor.scriptName-is-valid> building '/nix/store/8zwfhplgncayi9s684hndv3m16lapsxw-mpvScripts.acompressor.scriptName-is-valid.drv'
mpvScripts.acompressor.single-main-in-script-dir> building '/nix/store/9zpfq8ynhff4h9w66af40r0pczjyswvd-mpvScripts.acompressor.single-main-in-script-dir.drv'
mpvScripts.acompressor.single-main-in-script-dir> This script isn't dir-packaged
┏━ Dependency Graph with 2 roots:
┃ ✔︎ mpvScripts.acompressor.scriptName-is-valid 
┃ ✔︎ mpvScripts.acompressor.single-main-in-script-dir 
┣━━━ Builds          
┗━ ∑︎ ⏵︎ 0 │ ✔︎ 2 │ ⏳︎ 0 │ Finished at 02:58:44 after 3s
/nix/store/wms1raq1h3pfj8vhfsnykccd1vjzlz8b-mpvScripts.acompressor.scriptName-is-valid
/nix/store/h35dnwhk82fy8xgbdip8c3w2d2igigvc-mpvScripts.acompressor.single-main-in-script-dir
```

Its found at `.tests` but not in `.passthru.tests` which ofborg uses
