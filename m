From: "rhelmot" <rhelmot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] autoconf-archive: Fix build on FreeBSD
Date: Wed, 15 May 2024 04:59:38 +0000
Message-ID: <311760.c2111588668@nixpkgs.nixlore.dev>
In-Reply-To: <311760@nixpkgs.nixlore.dev>
References: <311760@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/311760#issuecomment-2111588668
X-GitHub-Login: rhelmot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
       last 25 log lines:                                                                                                          
       > cd "$am__cwd"; \                                                                                                          
       > if /nix/store/5fxljnxqia0f76xfykzqrr6p60yrkv1c-bash/bin/bash '/build/autoconf-archive-2023.02.20/build-aux/missing' makeinfo   -I . \
       >  -o autoconf-archive.info autoconf-archive.texi; \                                                                        
       > then \                                                                                                                    
       >   rc=0; \                                                                                                                 
       >   CDPATH="${ZSH_VERSION+.}:" && cd .; \                                                                                   
       > else \                                                                                                                    
       >   rc=$?; \                                                                                                                
       >   CDPATH="${ZSH_VERSION+.}:" && cd . && \                                                                                 
       >   $restore $backupdir/* `echo "./autoconf-archive.info" | sed 's|[^/]*$||'`; \                          
       > fi; \                                                                                                                     
       > rm -rf $backupdir; exit $rc                                                                                               
       > /build/autoconf-archive-2023.02.20/build-aux/missing: line 81: makeinfo: command not found              
       > WARNING: 'makeinfo' is missing on your system.                                                                            
       >          You should only need it if you modified a '.texi' file, or                                  
       >          any other file indirectly affecting the aspect of the manual.                                     
       >          You might want to install the Texinfo package:                                                                                                                                                                                                      
       >          <https://www.gnu.org/software/texinfo/>
       >          The spurious makeinfo call might also be the consequence of
       >          using a buggy 'make' (AIX, DU, IRIX), in which case you might
       >          want to install GNU make:
       >          <https://www.gnu.org/software/make/>
       > make[1]: *** [Makefile:325: autoconf-archive.info] Error 127
       > make[1]: Leaving directory '/build/autoconf-archive-2023.02.20/doc'
       > make: *** [Makefile:420: install-recursive] Error 1
       For full logs, run 'nix-store -l /nix/store/3ypq5y2pdmdwh3m0rqjgmf6jivm8hrxm-autoconf-archive-2023.02.20.drv'.
```
I believe this is in turn because of https://github.com/NixOS/nixpkgs/pull/311795/files#diff-4b5da784f51cdf538452c429273232dce5d0155b75dd461ab67c0d7665c07322. We have to change `uname` unqualified to `/nix/store/.../bin/uname`, which triggers the rebuild.
