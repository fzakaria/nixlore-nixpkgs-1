From: "xdevs23" <xdevs23@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: systemd: As of v257, transfer definitions should have the '.transfer' extension.
Date: Sat, 17 May 2025 09:55:13 +0000
Message-ID: <405074.c2888260845@nixpkgs.nixlore.dev>
In-Reply-To: <405074@nixpkgs.nixlore.dev>
References: <405074@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/405074#issuecomment-2888260845
X-GitHub-Login: xdevs23
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think there are two ways this could be solved.

**1: Add a parameter to `utils.systemdUtils.lib.definitions`, allowing to specify the extension** 

```nix
   definitions = 
     directoryName: format: definitionAttrs: fileExtension:
     let 
       listOfDefinitions = mapAttrsToList (name: format.generate "${name}.${fileExtension}") definitionAttrs; 
     in 
     pkgs.runCommand directoryName { } '' 
       mkdir -p $out 
       ${(concatStringsSep "\n" (map (pkg: "cp ${pkg} $out/${pkg.name}") listOfDefinitions))} 
     ''; 
```

However, this would require a change on every use-site.

**2: Add another function for .transfer files**

```nix
   transferDefinitions = 
     directoryName: format: definitionAttrs: 
     let 
       listOfDefinitions = mapAttrsToList (name: format.generate "${name}.transfer") definitionAttrs; 
     in 
     pkgs.runCommand directoryName { } '' 
       mkdir -p $out 
       ${(concatStringsSep "\n" (map (pkg: "cp ${pkg} $out/${pkg.name}") listOfDefinitions))} 
     ''; 
```

Then change use-site to:

```nix
 definitionsDirectory = utils.systemdUtils.lib.transferDefinitions "sysupdate.d" format cfg.transfers; 
```
