From: "expenses" <expenses@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] shadps4: init at 0.3.0-unstable-2024-10-13
Date: Tue, 01 Oct 2024 10:10:11 +0000
Message-ID: <340215.c2385378162@nixpkgs.nixlore.dev>
In-Reply-To: <340215@nixpkgs.nixlore.dev>
References: <340215@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/340215#issuecomment-2385378162
X-GitHub-Login: expenses
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @henkery I also had this and ran `gdb` which shows a trace related to it being unable to load the correct X11 libs. I reused a devshell from a previous project in order to get that stuff to work:


```nix
shad2 = with pkgs; writeShellApplication {
            name = "shad2";
            text = ''${shadps4}/bin/shadps4 "$@"'';
            runtimeEnv.LD_LIBRARY_PATH = lib.makeLibraryPath [
              xorg.libXi

            ];
          };
```

~~this works equally well.~~

Edit:

```nix
  fixupPhase = '' 
     patchelf --add-rpath ${lib.makeLibraryPath [ vulkan-loader xorg.libXi ]} \ 
       $out/bin/shadps4 
   '';
```
