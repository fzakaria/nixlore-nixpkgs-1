From: "sss123next" <sss123next@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: steam-run
Date: Tue, 20 Feb 2024 21:40:19 +0000
Message-ID: <289232.c1955162931@nixpkgs.nixlore.dev>
In-Reply-To: <289232@nixpkgs.nixlore.dev>
References: <289232@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/289232#issuecomment-1955162931
X-GitHub-Login: sss123next
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

only maybe relevant changes is pipewire, it's defined like this:

```
self: super: { 
      wireplumber = with super; wireplumber.overrideAttrs ( 
        oldAttrs: rec { 
          version = "git"; 
          src = fetchGit {  
            url = "https://gitlab.freedesktop.org/pipewire/wireplumber"; 
            ref = "master"; 
            rev = "b703c01d4cf9e68cd26fd59e236b33fa06823a1e"; 
          };  
        } 
        ); 
          pipewire = with super; pipewire.overrideAttrs ( 
        oldAttrs: rec {  
          version = "git";  
          src = fetchGit {   
            url = "https://gitlab.freedesktop.org/pipewire/pipewire";  
            ref = "master";  
            rev = "858d4e9e1c93d4c356c21530c7d09bacf244fd8b"; 
          };   
          buildInputs = oldAttrs.buildInputs ++ [ libapparmor ];  
          mesonFlags = oldAttrs.mesonFlags ++ [  
            "-Dsnap=disabled"  
            "-Dlibcamera=disabled"  
          ];  
        }     
        );  
} 

```
