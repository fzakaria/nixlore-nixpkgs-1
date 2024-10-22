From: "BachErik" <BachErik@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] norisk-client: init at 0.5.10
Date: Tue, 22 Oct 2024 17:53:23 +0000
Message-ID: <349304.c2429903366@nixpkgs.nixlore.dev>
In-Reply-To: <349304@nixpkgs.nixlore.dev>
References: <349304@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/349304#issuecomment-2429903366
X-GitHub-Login: BachErik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

1. I have pulled this pr branch
2. 
```bash
cd nixpkgs
nix-build -A noriskclient-launcher
```
And the following error occurred:
```bash
bacherik@nixos  ~/Documents/nixpkgs   norisk-client  nix-build -A noriskclient-launcher
error:
       … while calling the 'abort' builtin
         at /home/bacherik/Documents/nixpkgs/lib/customisation.nix:269:13:
          268|        # which is especially relevant with allowAliases = false
          269|        else abort "lib.customisation.callPackageWith: ${error}";
             |             ^
          270|

       error: evaluation aborted with the following error message: 'lib.customisation.callPackageWith: Function called without required argument "webkitgtk_4_0" at /home/bacherik/Documents/nixpkgs/pkgs/by-name/no/noriskclient-launcher/package.nix:17, did you mean "webkitgtk_4_1", "webkitgtk_5_0" or "webkitgtk_6_0"?'
 ✘ bacherik@nixos  ~/Documents/nixpkgs   norisk-client 
```


But a friend of mine also tested it, and it has worked for him.
