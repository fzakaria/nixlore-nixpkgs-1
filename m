From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jellyfin-tui:1.1.3->1.2.1
Date: Wed, 25 Jun 2025 19:06:00 +0000
Message-ID: <419402.c3005849403@nixpkgs.nixlore.dev>
In-Reply-To: <419402@nixpkgs.nixlore.dev>
References: <419402@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/419402#issuecomment-3005849403
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> For some reason the install check is throwing "Did not find version 1.2.0 in the output of the command /nix/store/xkhbfjm41mmmaq6s8pyihdrn4m3aikxy-jellyfin-tui-1.2.0/bin/jellyfin-tui --version".

I made this patch:

```patch
diff --git a/pkgs/by-name/je/jellyfin-tui/package.nix b/pkgs/by-name/je/jellyfin-tui/package.nix
index 1b9d481881fb..63cab588a53f 100644
--- a/pkgs/by-name/je/jellyfin-tui/package.nix
+++ b/pkgs/by-name/je/jellyfin-tui/package.nix
@@ -29,6 +29,9 @@ rustPlatform.buildRustPackage rec {
     mpv
   ];
 
+  postBuild = ''
+    set -x
+  '';
   nativeInstallCheckInputs = [
     versionCheckHook
   ];
```

and see this output during the build:

```
jellyfin-tui> ++++ _handleCmdOutput /nix/store/71wnj9i3mlgn2n8j6snckjvxf9mxymsm-jellyfin-tui-1.2.0/bin/jellyfin-tui --version                                                                                                                                                                                                                                                                                                                                                                 
jellyfin-tui> ++++ local versionOutput                                                                                                                                                                                                                                                                                                                                                                                                                                                        
jellyfin-tui> +++++ sed -e 's|/nix/store/[^/ ]*/|{{storeDir}}/|g'                                                                                                                                                                                                                                                                                                                                                                                                                             
jellyfin-tui> ++++++ basename /nix/store/71wnj9i3mlgn2n8j6snckjvxf9mxymsm-jellyfin-tui-1.2.0/bin/jellyfin-tui                                                                                                                                                                                                                                                                                                                                                                                 
jellyfin-tui> +++++ env --chdir=/ --argv0=jellyfin-tui --ignore-environment /nix/store/71wnj9i3mlgn2n8j6snckjvxf9mxymsm-jellyfin-tui-1.2.0/bin/jellyfin-tui --version                                                                                                                                                                                                                                                                                                                         
jellyfin-tui> +++++ true                                                                                                                                                                                                                                                                                                                                                                                                                                                                      
jellyfin-tui> ++++ versionOutput='Failed to open lock file: No such file or directory (os error 2)'                                                                                                                                                                                                                                                                                                                                                                                           
jellyfin-tui> ++++ [[ Failed to open lock file: No such file or directory (os error 2) =~ 1\.2\.0 ]]                                                                                                                                                                                                                                                                                                                                                                                          
jellyfin-tui> ++++ echoPrefix='Did not'                                                                                                                                                                                                                                                                                                                                                                                                                                                       
jellyfin-tui> ++++ echo 'Did not'                                                                                                                                                                                                                                                                                                                                                                                                                                                             
jellyfin-tui> ++++ echo 'Did not' find version 1.2.0 in the output of the command /nix/store/71wnj9i3mlgn2n8j6snckjvxf9mxymsm-jellyfin-tui-1.2.0/bin/jellyfin-tui --version                                                                                                                                                                                                                                                                                                                   
jellyfin-tui> Did not find version 1.2.0 in the output of the command /nix/store/71wnj9i3mlgn2n8j6snckjvxf9mxymsm-jellyfin-tui-1.2.0/bin/jellyfin-tui --version                                                                                                                                                                                                                                                                                                                               
jellyfin-tui> ++++ echo 'Failed to open lock file: No such file or directory (os error 2)'                                                                                                                                                                                                                                                                                                                                                                                                    
jellyfin-tui> Failed to open lock file: No such file or directory (os error 2)                                                                                                                                                                                                                                                                                                                                                                                                                
```

I wondered why the version check hook didn't print the full output by default, but it seems it does (after undoing my patch):

```
jellyfin-tui> Running phase: installCheckPhase                                                                                                                                                                                                                                                                                                                                                                                                                                                
jellyfin-tui> Executing versionCheckPhase                                                                                                                                                                                                                                                                                                                                                                                                                                                     
jellyfin-tui> Did not find version 1.2.0 in the output of the command /nix/store/xkhbfjm41mmmaq6s8pyihdrn4m3aikxy-jellyfin-tui-1.2.0/bin/jellyfin-tui --version                                                                                                                                                                                                                                                                                                                               
jellyfin-tui> Failed to open lock file: No such file or directory (os error 2)                                                                                                                                                                                                                                                                                                                                                                                                                
```

Maybe it tries to put a lock file in $HOME? Run it under strace to see what it does (or tries to do).
