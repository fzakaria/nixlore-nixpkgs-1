From: "different-error" <different-error@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nordvpn: init at 5.2.0
Date: Tue, 17 Jun 2025 09:07:51 +0000
Message-ID: <406725.c2979562715@nixpkgs.nixlore.dev>
In-Reply-To: <406725@nixpkgs.nixlore.dev>
References: <406725@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/406725#issuecomment-2979562715
X-GitHub-Login: different-error
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Latest changes:
- add **nordvpnd.socket** systemd configuration
- add **nordvpn.desktop** to fix `nordvpn login`
- use gokogori patch in an attempt to fix `chmod +w` permission issues

Verified that `nordvpn login` works as expected. The `systemctl status nordvpnd.socket`confirms `active (running)`. Verified that vpn works using both OPENVPN and NORDLYNX.





> @ruffsl and @SanferDsouza, I was able to enable meshnet support with the following changes:
> 
>     1. Add libtelio required for meshnet support (see comments to why Cargo.lock patches are needed):
> 
> 
> ```nix
> # overlays/libtelio/default.nix
> { lib
> , fetchFromGitHub
> , rustPlatform
> }:
> rustPlatform.buildRustPackage rec {
>   pname = "libtelio";
>   version = "5.1.9";
> 
>   src = fetchFromGitHub {
>     owner = "NordSecurity";
>     repo = "libtelio";
>     rev = "v${version}";
>     hash = "sha256-2/3JN+o+7KpOChsOkYxsD8FXsQFtkCQut11vgIaYs+o=";
>   };
> 
>   # TODO: temporarily disable tests
>   dontCargoCheck = true;
> 
>   cargoLock = {
>     # fix the lockfile
>     # 1. it specifies system-configuration and system-configuration-sys twice, as described in the bug
>     #    https://github.com/NixOS/nixpkgs/issues/183344
>     # 2. add rustls-webpki@0.102 explicitly to fix compilation issue
>     #    https://github.com/MystenLabs/sui/issues/21509#issuecomment-2729655321
>     lockFile = ./Cargo.lock;
>     outputHashes = {
>       "boringtun-0.6.0" = "sha256-NYSyJhM8h3sRhdlfSyjLq4tqhLToiEwGyxb8rdGA5zM=";
>       "dispatch-0.2.0" = "sha256-nX1+sfLI3H8xz95d04JeO5QY+8BRpitWKKUeGWfVrdI=";
>       "hickory-proto-0.24.0" = "sha256-L4FHJPkUuNegEpC/JVf0Ssp7TWq6bI+eQA+DHyae2O0=";
>       "nat-detect-0.1.7" = "sha256-XmWpsOVTH3RaVTYuH3jbIh9iOVmBoEVuzPIspeUhsDY=";
>       "system-configuration-0.5.1" = "sha256-0TnVVM2rpzjaeNJPV0AcJrXge6YaBxWO6SmHpSIFwBI=";
>       "uniffi-0.3.1+v0.25.0" = "sha256-7+wiFetSaSheRUrbbMUH3ZM8jWOy3o8mpO/csU5oMbA=";
>       "wireguard-nt-1.0.0" = "sha256-i00ug3DbYikADzP22/okssDNeLbsjZjVWfK+UsbaKvM=";
>     };
>   };
> 
>   # it tries to write to lock file during the build, so need to copy the file explicitly
>   postPatch = ''
>     cp -f ${./Cargo.lock} Cargo.lock
>   '';
> 
>   # https://github.com/NordSecurity/libtelio/tree/${src.rev}?tab=readme-ov-file#build
>   env.VERSION = version;
>   env.BYPASS_LLT_SECRETS = 1;
> 
>   meta = with lib; {
>     description = "A library providing networking utilities for NordVPN VPN and meshnet functionality";
>     homepage = "https://github.com/NordSecurity/libtelio";
>     changelog = "https://github.com/NordSecurity/libtelio/blob/${src.rev}/changelog.md";
>     license = licenses.gpl3Only;
>   };
> }
> ```
> 
>     2. libtelio's patched `overlays/libtelio/Cargo.lock` contents (collapsed):
> 
> 
> Cargo.lock
> 
>     3. Compile nordvpn with meshnet support (I used overlays to override the existing expression). Note, that `go123` is _required_ to compile nordvpn with telio support bc of [ cmd/cgo: compiler accepts invalid declaration of methods on aliases to C types golang/go#60725](https://github.com/golang/go/issues/60725).
> 
> 
> ```nix
> (final: prev: {
>   libtelio-nordvpn = final.callPackage ./nordvpn-libtelio { };
>   nordvpn = (prev.nordvpn.override {
>     buildGoModule = final.buildGo123Module;
>   }).overrideAttrs ({ buildInputs ? [ ], tags ? [ ], ... }: {
>     patches = [ ./test-nordvpn/fix-etc-hosts.patch ];
>     buildInputs = buildInputs ++ [ final.libtelio-nordvpn ];
>     tags = tags ++ [ "telio" ];
>   });
> })
> ```
> 
>     4. Note, that nordpvn wants to write to `/etc/hosts` in runtime when you enable meshnet, so we need to patch it (`fix-etc-hosts.patch`):
> 
> 
> ```diff
> diff --git a/daemon/dns/hosts.go b/daemon/dns/hosts.go
> index 7045005..11c0dff 100644
> --- a/daemon/dns/hosts.go
> +++ b/daemon/dns/hosts.go
> @@ -12,7 +12,7 @@ import (
>  )
>  
>  const (
> -	HostsFilePath = "/etc/hosts"
> +	HostsFilePath = "/etc/hosts.nordvpn"
>  	mark          = "# NordVPN"
>  )
> ```
> 
>     5. Modify `nordvpn` expression and add `libtelio-nordvpn`:
> 
> 
> ```nix
> (final: prev: {                                                
>   # ===== NORDVPN RELATED =======                              
>   libtelio = final.callPackage ./overlays/libtelio { };
>   nordvpn = (prev.nordvpn.override {                           
>     buildGoModule = final.buildGo123Module;                    
>   }).overrideAttrs ({ buildInputs ? [ ], tags ? [ ], ... }: {  
>     patches = [ ./overlays/nordvpn/fix-etc-hosts.patch ];      
>     buildInputs = buildInputs ++ [ final.libtelio-nordvpn ];   
>     tags = tags ++ [ "telio" ];                                
>   });                                                          
>   # ===== NORDVPN RELATED =======                              
> })                                                                                               
> ```
> 
>     6. Now use `dnsmasq` (as i wasn't able to achieve that with resolved) in order to load hosts from this `/etc/hosts.nordvpnd` in `configuration.nix`. Every time you add new hosts to meshnet you'd need to run `systemctl reload dnsmasq.service` (this can be probably automated somehow?):
> 
> 
> ```nix
> ...
> # ===== NORDVPN RELATED =======                
> services.nordvpn.enable = true;                
> environment.etc."hosts.nordvpn" = {            
>   mode = "0644";                               
>   user = "nordvpn";                            
>   group = "nordvpn";                           
>   text = "";                                   
> };                                             
> networking.firewall.checkReversePath = false;  
> networking.firewall.enable = true;             
> networking.nameservers = [ "127.0.0.1" ];     # use dnsmasq
> services.resolved.enable = lib.mkForce false;  # current nixos-module for nordvpn uses systemd-resolved
> services.dnsmasq = {                           
>   enable = true;                               
>   alwaysKeepRunning = true;                    
>   settings = {                                 
>     addn-hosts = "/etc/hosts.nordvpn";         
>   };                                           
> };                                             
> # ===== NORDVPN RELATED =======            
> ...    
> ```

Thanks for the detailed explanation! I'm still working on this. While I try to get meshnet up and running, I'd like to *avoid blocking* on it and add the change in the next PR.
