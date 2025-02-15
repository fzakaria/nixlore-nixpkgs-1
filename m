From: "aciceri" <aciceri@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/dump1090-fa: init
Date: Sat, 15 Feb 2025 15:49:11 +0000
Message-ID: <381375.c2660978687@nixpkgs.nixlore.dev>
In-Reply-To: <381375@nixpkgs.nixlore.dev>
References: <381375@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/381375#issuecomment-2660978687
X-GitHub-Login: aciceri
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Marking this as "ready for review", just hardened the service and added a release note into the changelog.
Here the output of `systemd-analyze security dump1090-fa.service `:
```
  NAME                                                        DESCRIPTION                                                               EXPOSURE
✓ SystemCallFilter=~@swap                                     System call deny list defined for service, and @swap is included          
✓ SystemCallFilter=~@resources                                System call deny list defined for service, and @resources is included     
✓ SystemCallFilter=~@reboot                                   System call deny list defined for service, and @reboot is included        
✓ SystemCallFilter=~@raw-io                                   System call deny list defined for service, and @raw-io is included        
✓ SystemCallFilter=~@privileged                               System call deny list defined for service, and @privileged is included    
✓ SystemCallFilter=~@obsolete                                 System call deny list defined for service, and @obsolete is included      
✓ SystemCallFilter=~@mount                                    System call deny list defined for service, and @mount is included         
✓ SystemCallFilter=~@module                                   System call deny list defined for service, and @module is included        
✓ SystemCallFilter=~@debug                                    System call deny list defined for service, and @debug is included         
✓ SystemCallFilter=~@cpu-emulation                            System call deny list defined for service, and @cpu-emulation is included 
✓ SystemCallFilter=~@clock                                    System call deny list defined for service, and @clock is included         
✓ RemoveIPC=                                                  Service user cannot leave SysV IPC objects around                         
✗ RootDirectory=/RootImage=                                   Service runs within the host's root directory                                  0.1
✗ SupplementaryGroups=                                        Service runs with supplementary groups                                         0.1
✓ User=/DynamicUser=                                          Service runs under a transient non-root user identity                     
✓ CapabilityBoundingSet=~CAP_SYS_TIME                         Service processes cannot change the system clock                          
✓ NoNewPrivileges=                                            Service processes cannot acquire new privileges                           
✓ AmbientCapabilities=                                        Service process does not receive ambient capabilities                     
✗ PrivateDevices=                                             Service potentially has access to hardware devices                             0.2
✗ CapabilityBoundingSet=~CAP_LINUX_IMMUTABLE                  Service may mark files immutable                                               0.1
✗ CapabilityBoundingSet=~CAP_BPF                              Service may load BPF programs                                                  0.1
✗ CapabilityBoundingSet=~CAP_SYS_TTY_CONFIG                   Service may issue vhangup()                                                    0.1
✓ SystemCallArchitectures=                                    Service may execute system calls only with native ABI                     
✗ RestrictAddressFamilies=~AF_NETLINK                         Service may allocate netlink sockets                                           0.1
✗ RestrictAddressFamilies=~AF_UNIX                            Service may allocate local sockets                                             0.1
✗ RestrictAddressFamilies=~…                                  Service may allocate exotic sockets                                            0.3
✗ RestrictAddressFamilies=~AF_(INET|INET6)                    Service may allocate Internet sockets                                          0.3
✗ RestrictRealtime=                                           Service may acquire realtime scheduling                                        0.1
✓ ProtectSystem=                                              Service has strict read-only access to the OS file hierarchy              
✓ ProtectProc=                                                Service has restricted access to process tree (/proc hidepid=)            
✓ CapabilityBoundingSet=~CAP_SYS_RAWIO                        Service has no raw I/O access                                             
✓ CapabilityBoundingSet=~CAP_SYS_PTRACE                       Service has no ptrace() debugging abilities                               
✓ CapabilityBoundingSet=~CAP_SYS_(NICE|RESOURCE)              Service has no privileges to change resource use parameters               
✓ CapabilityBoundingSet=~CAP_NET_ADMIN                        Service has no network configuration privileges                           
✓ CapabilityBoundingSet=~CAP_NET_(BIND_SERVICE|BROADCAST|RAW) Service has no elevated networking privileges                             
✗ DeviceAllow=                                                Service has no device ACL                                                      0.2
✓ CapabilityBoundingSet=~CAP_AUDIT_*                          Service has no audit subsystem access                                     
✓ CapabilityBoundingSet=~CAP_SYS_ADMIN                        Service has no administrator privileges                                   
✓ PrivateNetwork=                                             Service has no access to the host's network                               
✓ PrivateTmp=                                                 Service has no access to other software's temporary files                 
✓ ProcSubset=                                                 Service has no access to non-process /proc files (/proc subset=)          
✓ CapabilityBoundingSet=~CAP_SYSLOG                           Service has no access to kernel logging                                   
✓ ProtectHome=                                                Service has no access to home directories                                 
✓ KeyringMode=                                                Service doesn't share key material with other services                    
✓ Delegate=                                                   Service does not maintain its own delegated control group subtree         
✓ PrivateUsers=                                               Service does not have access to other users                               
✗ IPAddressDeny=                                              Service does not define an IP address allow list                               0.2
✓ NotifyAccess=                                               Service child processes cannot alter service state                        
✓ ProtectClock=                                               Service cannot write to the hardware clock or system clock                
✓ CapabilityBoundingSet=~CAP_SYS_PACCT                        Service cannot use acct()                                                 
✓ CapabilityBoundingSet=~CAP_KILL                             Service cannot send UNIX signals to arbitrary processes                   
✓ ProtectKernelLogs=                                          Service cannot read from or write to the kernel log ring buffer           
✓ CapabilityBoundingSet=~CAP_WAKE_ALARM                       Service cannot program timers that wake up the system                     
✓ CapabilityBoundingSet=~CAP_(DAC_*|FOWNER|IPC_OWNER)         Service cannot override UNIX file/IPC permission checks                   
✓ ProtectControlGroups=                                       Service cannot modify the control group file system                       
✓ CapabilityBoundingSet=~CAP_IPC_LOCK                         Service cannot lock memory into RAM                                       
✓ ProtectKernelModules=                                       Service cannot load or read kernel modules                                
✓ CapabilityBoundingSet=~CAP_SYS_MODULE                       Service cannot load kernel modules                                        
✓ CapabilityBoundingSet=~CAP_SYS_BOOT                         Service cannot issue reboot()                                             
✓ CapabilityBoundingSet=~CAP_SYS_CHROOT                       Service cannot issue chroot()                                             
✓ PrivateMounts=                                              Service cannot install system mounts                                      
✓ CapabilityBoundingSet=~CAP_BLOCK_SUSPEND                    Service cannot establish wake locks                                       
✓ MemoryDenyWriteExecute=                                     Service cannot create writable executable memory mappings                 
✓ RestrictNamespaces=~user                                    Service cannot create user namespaces                                     
✓ RestrictNamespaces=~pid                                     Service cannot create process namespaces                                  
✓ RestrictNamespaces=~net                                     Service cannot create network namespaces                                  
✓ RestrictNamespaces=~uts                                     Service cannot create hostname namespaces                                 
✓ RestrictNamespaces=~mnt                                     Service cannot create file system namespaces                              
✓ CapabilityBoundingSet=~CAP_LEASE                            Service cannot create file leases                                         
✓ CapabilityBoundingSet=~CAP_MKNOD                            Service cannot create device nodes                                        
✓ RestrictNamespaces=~cgroup                                  Service cannot create cgroup namespaces                                   
✓ RestrictNamespaces=~ipc                                     Service cannot create IPC namespaces                                      
✓ ProtectHostname=                                            Service cannot change system host/domainname                              
✓ CapabilityBoundingSet=~CAP_(CHOWN|FSETID|SETFCAP)           Service cannot change file ownership/access mode/capabilities             
✓ CapabilityBoundingSet=~CAP_SET(UID|GID|PCAP)                Service cannot change UID/GID identities/capabilities                     
✓ LockPersonality=                                            Service cannot change ABI personality                                     
✓ ProtectKernelTunables=                                      Service cannot alter kernel tunables (/proc/sys, …)                       
✓ RestrictAddressFamilies=~AF_PACKET                          Service cannot allocate packet sockets                                    
✓ CapabilityBoundingSet=~CAP_MAC_*                            Service cannot adjust SMACK MAC                                           
✓ RestrictSUIDSGID=                                           SUID/SGID file creation by service is restricted                          
✗ UMask=                                                      Files created by service are world-readable by default                         0.1

→ Overall exposure level for dump1090-fa.service: 1.3 OK 🙂
```
[Here](https://github.com/NixOS/nixpkgs/pull/381375#discussion_r1955533767) an explanation for the renaming.
