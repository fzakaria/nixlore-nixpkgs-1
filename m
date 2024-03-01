From: "Rucadi" <Rucadi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] compiler-explorer: init at 10723
Date: Fri, 01 Mar 2024 15:45:19 +0000
Message-ID: <290706.rc1509179981@nixpkgs.nixlore.dev>
In-Reply-To: <290706.rc1508890648@nixpkgs.nixlore.dev>
References: <290706@nixpkgs.nixlore.dev> <290706.rc1508890648@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/290706#discussion_r1509179981
X-GitHub-Login: Rucadi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/co/compiler-explorer/package.nix b/pkgs/by-name/co/compiler-explorer/package.nix
> @@ -0,0 +1,144 @@
> [...]
> +     cd $out
> +     cp ${ceConfigFile} etc/config/compiler-explorer.defaults.properties
> +     cp ${executionConfigFile} etc/config/execution.defaults.properties
> +     cp ${cConfigFile} etc/config/c.defaults.properties
> +     cp ${cppConfigFile} etc/config/c++.defaults.properties
> +     cp ${rustConfigFile} etc/config/rust.defaults.properties
> +     cp ${pythonConfigFile} etc/config/python.defaults.properties
> +     cp ${goConfigFile} etc/config/go.defaults.properties

```
rucadi@Rucadi:~/ce/nixpkgs$ ls -lah result_nm/
total 12K
dr-xr-xr-x  3 rucadi rucadi 4.0K Mar  1 16:44 .
drwxr-xr-x 11 rucadi rucadi 4.0K Mar  1 16:44 ..
dr-xr-xr-x  7 root   root   4.0K Mar  1 16:44 etc


rucadi@Rucadi:~/ce/nixpkgs$ nix run  .#compiler-explorer --  --rootDir=/home/rucadi/ce/nixpkgs/result_nm/etc
```


This seems to work without any problems! Nice! Then probably all the configurations should be handled by a nixos module and create a home-manager module for configs
