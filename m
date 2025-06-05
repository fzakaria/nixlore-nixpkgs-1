From: "soywod" <soywod@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rust: fix duplicate targets in cargo config
Date: Thu, 05 Jun 2025 09:15:48 +0000
Message-ID: <414166.c2943394319@nixpkgs.nixlore.dev>
In-Reply-To: <414166@nixpkgs.nixlore.dev>
References: <414166@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/414166#issuecomment-2943394319
X-GitHub-Login: soywod
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In fact, it seems to be specific to static aarch64 darwin build. The current fix works, but leads to `library not found for -liconv`, which makes me think that the wrong linker is used.

Would it make sense to do something like:

```nix
cargoConfig =                                                                                        
  lib.optionalString (stdenv.hostPlatform.rust.rustcTarget != stdenv.targetPlatform.rust.rustcTarget)
    ''                                                                                               
      [target."${stdenv.targetPlatform.rust.rustcTarget}"]                                           
      "linker" = "${pkgsTargetTarget.stdenv.cc}/bin/${pkgsTargetTarget.stdenv.cc.targetPrefix}cc"    
      "rustflags" = [ "-C", "target-feature=${                                                       
        if pkgsTargetTarget.stdenv.targetPlatform.isStatic then "+" else "-"                         
      }crt-static" ]                                                                                 
    ''                                                                                               
  + ''                                                                                               
    [target."${stdenv.hostPlatform.rust.rustcTarget}"]                                               
    "linker" = "${stdenv.cc}/bin/${stdenv.cc.targetPrefix}cc"                                        
    "rustflags" = [ "-C", "target-feature=${                                                         
      if stdenv.hostPlatform.isStatic then "+" else "-"                                              
    }crt-static" ]                                                                                   
  '';                                                                                                
```

Is it technically possible to have a `hostPlatform` with `isStatic = true`?
