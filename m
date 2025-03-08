From: "ser" <ser@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: kea: High Availability issues
Date: Sat, 08 Mar 2025 11:54:58 +0000
Message-ID: <387935.c2708230114@nixpkgs.nixlore.dev>
In-Reply-To: <387935@nixpkgs.nixlore.dev>
References: <387935@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/387935#issuecomment-2708230114
X-GitHub-Login: ser
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I am attaching a full example for a primary server for reference if someone needs it in future:

```
          "hooks-libraries" = [                                                                                                                                                    
            {                                                                                                                                                                      
              "library" = "${pkgs.kea}/lib/kea/hooks/libdhcp_lease_cmds.so";                                                                                                       
            }                                                                                                                                                                      
            {                                                                                                                                                                      
              "library" = "${pkgs.kea}/lib/kea/hooks/libdhcp_ha.so";                                                                                                               
              "parameters" = {                                                                                                                                                     
                "high-availability" = [                                                                                                                                            
                  {                                                                                                                                                                
                    "this-server-name" = "primary";                                                                                                                                
                    "mode" = "hot-standby";                                                                                                                                        
                    "peers" = [                                                                                                                                                    
                      {                                                                                                                                                            
                        "name" = "primary";                                                                                                                                        
                        "url" = "http://10.79.0.10:6666/";                                                                                                                         
                        "role" = "primary";                                                                                                                                        
                      }                                                                                                                                                            
                      {                                                                                                                                                            
                        "name" = "standby";                                                                                                                                        
                        "url" = "http://10.75.2.10:6666/";                                                                                                                         
                        "role" = "standby";                                                                                                                                        
                      }                                                                                                                                                            
                    ];                                                                                                                                                             
                  }                                                                                                                                                                
                ];                                                                                                                                                                 
              };                                                                                                                                                                   
            }                                                                                                                                                                      
          ];                      
```
