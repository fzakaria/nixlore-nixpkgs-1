From: "peigongdsd" <peigongdsd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: MissionCenter Flatpak: Call to Gatherer Ping method failed
Date: Thu, 07 Nov 2024 17:16:00 +0000
Message-ID: <349957.c2462804936@nixpkgs.nixlore.dev>
In-Reply-To: <349957@nixpkgs.nixlore.dev>
References: <349957@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/349957#issuecomment-2462804936
X-GitHub-Login: peigongdsd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Enable nix-ld like this
```
  programs.nix-ld = {                                                                                                                                                             
    enable = true;                                                                                                                                                                
    libraries = with pkgs;                                                                                                                                                        
      [                                                                                                                                                                           
        zlib                                                                                                                                                                      
        zstd                                                                                                                                                                      
        stdenv.cc.cc                                                                                                                                                              
        stdenv.cc.cc.lib                                                                                                                                                          
        udev                                                                                                                                                                      
        dbus                                                                                                                                                                      
        mesa                                                                                                                                                                      
        libglvnd                                                                                                                                                                  
        curl                                                                                                                                                                      
        openssl                                                                                                                                                                   
        attr                                                                                                                                                                      
        libssh                                                                                                                                                                    
        bzip2                                                                                                                                                                     
        libxml2                                                                                                                                                                   
        acl                                                                                                                                                                       
        libsodium
        util-linux
        xz
        systemd
      ];
  };

```
I solved this problem long ago and has no idea which package is essential. You can try to find it out.
