From: "corngood" <corngood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] godot: add darwin support
Date: Tue, 27 Jan 2026 19:12:46 +0000
Message-ID: <420528.c3807021643@nixpkgs.nixlore.dev>
In-Reply-To: <420528@nixpkgs.nixlore.dev>
References: <420528@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/420528#issuecomment-3807021643
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That's great.  The tests with the binary export templates are passing.  Export using the source-built export template is broken, but that's because it doesn't output a macos.zip:

```
      > ERROR: Cannot export project with preset "build" due to configuration errors:                    
       > No export template found at the expected path:                                                   
       > /nix/var/nix/builds/nix-66690-3441734909/tmp.f8xPe2q5Hq/Library/Application Support/Godot/export_templates/4.6.stable/macos.zip
```

macos.zip is also an app bundle, essentially.

~@valentinegb are you aware of something in nixpkgs that does output an app bundle, so I can compare?~

NM, I figured it out:

```
/nix/store/x2rbyyj8rd25wvahmb9pqpn9b2p6i2iv-emacs-30.2/bin                                                                                                                                                                                                                                                                                                                                                                                
/nix/store/x2rbyyj8rd25wvahmb9pqpn9b2p6i2iv-emacs-30.2/bin/ctags                                                                                                                                                                                                                                                                                                                                                                          
/nix/store/x2rbyyj8rd25wvahmb9pqpn9b2p6i2iv-emacs-30.2/bin/etags                                                                                                                                                                                                                                                                                                                                                                          
/nix/store/x2rbyyj8rd25wvahmb9pqpn9b2p6i2iv-emacs-30.2/bin/ebrowse                                                                                                                                                                                                                                                                                                                                                                        
/nix/store/x2rbyyj8rd25wvahmb9pqpn9b2p6i2iv-emacs-30.2/bin/emacs                                                                                                                                                                                                                                                                                                                                                                          
/nix/store/x2rbyyj8rd25wvahmb9pqpn9b2p6i2iv-emacs-30.2/bin/emacsclient                                                                                                                                                                                                                                                                                                                                                                    
/nix/store/x2rbyyj8rd25wvahmb9pqpn9b2p6i2iv-emacs-30.2/bin/emacs-30.2                                                                                                                                                                                                                                                                                                                                                                     
/nix/store/x2rbyyj8rd25wvahmb9pqpn9b2p6i2iv-emacs-30.2/Applications                                                                                                                                                                                                                                                                                                                                                                       
/nix/store/x2rbyyj8rd25wvahmb9pqpn9b2p6i2iv-emacs-30.2/Applications/Emacs.app                                                                                                                                                                                                                                                                                                                                                             
/nix/store/x2rbyyj8rd25wvahmb9pqpn9b2p6i2iv-emacs-30.2/Applications/Emacs.app/Contents                                                                                                                                                                                                                                                                                                                                                    
/nix/store/x2rbyyj8rd25wvahmb9pqpn9b2p6i2iv-emacs-30.2/Applications/Emacs.app/Contents/MacOS                                                                                                                                                                                                                                                                                                                                              
/nix/store/x2rbyyj8rd25wvahmb9pqpn9b2p6i2iv-emacs-30.2/Applications/Emacs.app/Contents/MacOS/Emacs                                                                                                                                                                                                                                                                                                                                        
/nix/store/x2rbyyj8rd25wvahmb9pqpn9b2p6i2iv-emacs-30.2/Applications/Emacs.app/Contents/Resources                                                                                                                                                                                                                                                                                                                                          
/nix/store/x2rbyyj8rd25wvahmb9pqpn9b2p6i2iv-emacs-30.2/Applications/Emacs.app/Contents/Resources/English.lproj                                                                                                                                                                                                                                                                                                                            
/nix/store/x2rbyyj8rd25wvahmb9pqpn9b2p6i2iv-emacs-30.2/Applications/Emacs.app/Contents/Resources/English.lproj/InfoPlist.strings                                                                                                                                                                                                                                                                                                          
/nix/store/x2rbyyj8rd25wvahmb9pqpn9b2p6i2iv-emacs-30.2/Applications/Emacs.app/Contents/Resources/document.icns                                                                                                                                                                                                                                                                                                                            
/nix/store/x2rbyyj8rd25wvahmb9pqpn9b2p6i2iv-emacs-30.2/Applications/Emacs.app/Contents/Resources/Credits.html                                                                                                                                                                                                                                                                                                                             
/nix/store/x2rbyyj8rd25wvahmb9pqpn9b2p6i2iv-emacs-30.2/Applications/Emacs.app/Contents/Resources/Emacs.icns                                                                                                                                                                                                                                                                                                                               
/nix/store/x2rbyyj8rd25wvahmb9pqpn9b2p6i2iv-emacs-30.2/Applications/Emacs.app/Contents/native-lisp                                                                                                                                                                                                                                                                                                                                        
/nix/store/x2rbyyj8rd25wvahmb9pqpn9b2p6i2iv-emacs-30.2/Applications/Emacs.app/Contents/Info.plist                                                                                                                                                                                                                                                                                                                                         
/nix/store/x2rbyyj8rd25wvahmb9pqpn9b2p6i2iv-emacs-30.2/Applications/Emacs.app/Contents/PkgInfo 
```
