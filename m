From: "gravndal" <gravndal@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treewide: migrate nixos modules to networking.hosts
Date: Sun, 08 Jun 2025 18:36:36 +0000
Message-ID: <414780.c2954218096@nixpkgs.nixlore.dev>
In-Reply-To: <414780@nixpkgs.nixlore.dev>
References: <414780@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/414780#issuecomment-2954218096
X-GitHub-Login: gravndal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This broke eval for simple nixos containers like:

```
  containers.evalfailure.config =
    { ... }:
    {
      environment.systemPackages = [ pkgs.hello ];
    };
```

```
       … from call site                                                                                                                                                                     
         at /nix/store/wshl2a8akx0g41wkb8k5i3c8131y0lfx-source/nixos/modules/virtualisation/nixos-containers.nix:1087:28:                                                                   
         1086|         # Generate /etc/hosts entries for the containers.                                                                                                                    
         1087|         networking.hosts = lib.mapAttrs' (name: cfg: {                                                                                                                       
             |                            ^                                                                                                                                                 
         1088|           name = head (splitString "/" cfg.localAddress);                                                                                                                    
                                                                                                                                                                                            
       … while calling 'mapAttrs''                                                                                                                                                          
         at /nix/store/wshl2a8akx0g41wkb8k5i3c8131y0lfx-source/lib/attrsets.nix:1045:18:                                                                                                    
         1044|   */                                                                                                                                                                         
         1045|   mapAttrs' = f: set: listToAttrs (mapAttrsToList f set);                                                                                                                    
             |                  ^                                                                                                                                                           
         1046|                                                                                                                                                                              
                                                                                                                                                                                            
       … while calling the 'listToAttrs' builtin                                                                                                                                            
         at /nix/store/wshl2a8akx0g41wkb8k5i3c8131y0lfx-source/lib/attrsets.nix:1045:23:                                                                                                    
         1044|   */                                                                                                                                                                         
         1045|   mapAttrs' = f: set: listToAttrs (mapAttrsToList f set);                                                                                                                    
             |                       ^                                                                                                                                                      
         1046|                                                                                                                                                                              
                                                                                                                                                                                            
       … while evaluating the `name` attribute of an element of the list passed to builtins.listToAttrs                                                                                     
         at /nix/store/wshl2a8akx0g41wkb8k5i3c8131y0lfx-source/nixos/modules/virtualisation/nixos-containers.nix:1088:11:                                                                   
         1087|         networking.hosts = lib.mapAttrs' (name: cfg: {                                                                                                                       
         1088|           name = head (splitString "/" cfg.localAddress);                                                                                                                    
             |           ^                                                                                                                                                                  
         1089|           value = lib.optionals (cfg.localAddress != null) [ "${name}.containers" ];                                                                                         
                                                                                                                                                                                            
       … while calling the 'head' builtin                                                                                                                                                   
         at /nix/store/wshl2a8akx0g41wkb8k5i3c8131y0lfx-source/nixos/modules/virtualisation/nixos-containers.nix:1088:18:                                                                   
         1087|         networking.hosts = lib.mapAttrs' (name: cfg: {                                                                                                                       
         1088|           name = head (splitString "/" cfg.localAddress);                                                                                                                    
             |                  ^                                                                                                                                                           
         1089|           value = lib.optionals (cfg.localAddress != null) [ "${name}.containers" ];                                                                                         
                                                                                                                                                                                            
       … while calling 'addContextFrom'                                                                                                                                                     
         at /nix/store/wshl2a8akx0g41wkb8k5i3c8131y0lfx-source/lib/strings.nix:1645:25:                                                                                                     
         1644|   */                                                                                                                                                                         
         1645|   addContextFrom = src: target: substring 0 0 src + target;                                                                                                                  
             |                         ^                                                                                                                                                    
         1646|                                                                                                                                                                              
                                                                                                                                                                                            
       … while calling the 'substring' builtin                                                                                                                                              
         at /nix/store/wshl2a8akx0g41wkb8k5i3c8131y0lfx-source/lib/strings.nix:1645:33:                                                                                                     
         1644|   */                                                                                                                                                                         
         1645|   addContextFrom = src: target: substring 0 0 src + target;                                                                                                                  
             |                                 ^                                                                                                                                            
         1646|                                                                                                                                                                              
                                                                                                                                                                                            
       … while evaluating the third argument (the string) passed to builtins.substring                                                                                                      
                                                                                                                                                                                            
       error: cannot coerce null to a string: null
```
