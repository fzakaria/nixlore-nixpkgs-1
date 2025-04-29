From: "mapperfr" <mapperfr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: yabridgectl: could not find yabridge-host.exe
Date: Tue, 29 Apr 2025 12:47:45 +0000
Message-ID: <399465.c2838701778@nixpkgs.nixlore.dev>
In-Reply-To: <399465@nixpkgs.nixlore.dev>
References: <399465@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/399465#issuecomment-2838701778
X-GitHub-Login: mapperfr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi @kira-bruneau, thanks for your help! 

I've followed your suggestions, remove the overrides on `yabridge` and `yabridgetcl` and updated the system (`nix flake update`). I've also declared the `wineWowPackages.waylandFull` package in my config (not sure this was needed).

The issue is still here. I've got the same output than previously for `yabridgectl sync` and `yabridgectl status`.

Here's the output of yabridge-host.exe: 

```bash
$ yabridge-host.exe  
002c:fixme:winediag:loader_init wine-staging 9.21 is a testing version containing experimental patches.
002c:fixme:winediag:loader_init Please mention your exact version when filing bug reports on winehq.org.
0058:err:ntoskrnl:ServiceMain Failed to load L"C:\\windows\\system32\\win32k.sys"
0058:err:ntoskrnl:ServiceMain Failed to load L"C:\\windows\\system32\\drivers\\dxgkrnl.sys"
0058:err:ntoskrnl:ServiceMain Failed to load L"C:\\windows\\system32\\drivers\\dxgmms1.sys"
0084:err:ntoskrnl:ServiceMain Failed to load L"C:\\windows\\system32\\win32k.sys"
0084:err:ntoskrnl:ServiceMain Failed to load L"C:\\windows\\system32\\drivers\\dxgkrnl.sys"
0084:err:ntoskrnl:ServiceMain Failed to load L"C:\\windows\\system32\\drivers\\dxgmms1.sys"
0120:err:module:import_dll Library coml2.dll (which is needed by L"C:\\windows\\system32\\ole32.dll") not found
0120:err:module:import_dll Library ole32.dll (which is needed by L"Z:\\etc\\profiles\\per-user\\jeremy\\bin\\yabridge-host.exe.so") not found
0120:err:module:loader_init Importing dlls for L"Z:\\etc\\profiles\\per-user\\jeremy\\bin\\yabridge-host.exe.so" failed, status c0000135
```
