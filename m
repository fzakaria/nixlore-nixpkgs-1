From: "jchv" <jchv@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] undocker: 1.0.4 -> 1.2.2
Date: Fri, 10 May 2024 14:03:24 +0000
Message-ID: <310567.c2104669068@nixpkgs.nixlore.dev>
In-Reply-To: <310567@nixpkgs.nixlore.dev>
References: <310567@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/310567#issuecomment-2104669068
X-GitHub-Login: jchv
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That last change seems to work, but if you wanted to make it match the upstream Makefile closer, you do have a couple of options. First I think the upstream will include `v` in the version, so adding that seems like a good idea. You could also add the VCS hash: (refactored to not use `rec` which is somewhat discouraged these days)

```nix
{ lib                                                                                                                                                                                                                  
, buildGoModule                                                                                                                                                                                                        
, fetchFromGitea                                                                                                                                                                                                       
, git                                                                                                                                                                                                                  
}:                                                                                                                                                                                                                     
let                                                                                                                                                                                                                    
  version = "1.2.1";                                                                                                                                                                                                   
  src = fetchFromGitea {                                                                                                                                                                                               
    domain = "git.jakstys.lt";                                                                                                                                                                                         
    owner = "motiejus";                                                                                                                                                                                                
    repo = "undocker";                                                                                                                                                                                                 
    rev = "v${version}";                                                                                                                                                                                               
    hash = "sha256-d1QKnIO+O+mBQ7TA394FZisdHP2g4iVBK/cDwKryP1M=";                                                                                                                                                      
    leaveDotGit = true;                                                                                                                                                                                                
  };                                                                                                                                                                                                                   
in                                                                                                                                                                                                                     
buildGoModule {                                                                                                                                                                                                        
  pname = "undocker";                                                                                                                                                                                                  
  inherit version src;                                                                                                                                                                                                 
                                                                                                                                                                                                                       
  ldflags = [                                                                                                                                                                                                          
    "-X main.Version=v${version}"                                                                                                                                                                                      
  ];                                                                                                                                                                                                                   
                                                                                                                                                                                                                       
  nativeBuildInputs = [ git ];                                                                                                                                                                                         
                                                                                                                                                                                                                       
  postUnpack = ''                                                                                                                                                                                                      
    versionHash=$(git --git-dir $src/.git rev-parse --verify HEAD)                                                                                                                                                     
    ldflags+=" -X main.VersionHash=$versionHash"                                                                                                                                                                       
  '';                                                                                                                                                                                                                  
                                                                                                                                                                                                                       
  vendorHash = null;                                                                                                                                                                                                   
                                                                                                                                                                                                                       
  meta = with lib; {                                                                                                                                                                                                   
    homepage = "https://git.jakstys.lt/motiejus/undocker";                                                                                                                                                             
    description = "A CLI tool to convert a Docker image to a flattened rootfs tarball";                                                                                                                                
    license = licenses.asl20;                                                                                                                                                                                          
    maintainers = with maintainers; [ jordanisaacs motiejus ];                                                                                                                                                         
    mainProgram = "undocker";                                                                                                                                                                                          
  };                                                                                                                                                                                                                   
}
```

But that's a little bit ugly. To make it a bit simpler. you could even use the Makefile directly instead:

```nix
{ lib                                                                                                                                                                                                                  
, buildGoModule                                                                                                                                                                                                        
, fetchFromGitea                                                                                                                                                                                                       
, git                                                                                                                                                                                                                  
, gnumake                                                                                                                                                                                                              
}:                                                                                                                                                                                                                     
let                                                                                                                                                                                                                    
  version = "1.2.1";                                                                                                                                                                                                   
  src = fetchFromGitea {                                                                                                                                                                                               
    domain = "git.jakstys.lt";                                                                                                                                                                                         
    owner = "motiejus";                                                                                                                                                                                                
    repo = "undocker";                                                                                                                                                                                                 
    rev = "v${version}";                                                                                                                                                                                               
    hash = "sha256-d1QKnIO+O+mBQ7TA394FZisdHP2g4iVBK/cDwKryP1M=";                                                                                                                                                      
    leaveDotGit = true;                                                                                                                                                                                                
  };                                                                                                                                                                                                                   
in                                                                                                                                                                                                                     
buildGoModule {                                                                                                                                                                                                        
  pname = "undocker";                                                                                                                                                                                                  
  inherit version src;                                                                                                                                                                                                 
                                                                                                                                                                                                                       
  nativeBuildInputs = [ git gnumake ];                                                                                                                                                                                 
                                                                                                                                                                                                                       
  buildPhase = "make VSN=v${version}";                                                                                                                                                                                 
                                                                                                                                                                                                                       
  installPhase = "install -D undocker $out/bin/undocker";                                                                                                                                                              
                                                                                                                                                                                                                       
  vendorHash = null;                                                                                                                                                                                                   
                                                                                                                                                                                                                       
  meta = with lib; {                                                                                                                                                                                                   
    homepage = "https://git.jakstys.lt/motiejus/undocker";                                                                                                                                                             
    description = "A CLI tool to convert a Docker image to a flattened rootfs tarball";                                                                                                                                
    license = licenses.asl20;                                                                                                                                                                                          
    maintainers = with maintainers; [ jordanisaacs motiejus ];                                                                                                                                                         
    mainProgram = "undocker";                                                                                                                                                                                          
  };                                                                                                                                                                                                                   
}
```

I think either of these approaches would be fine. It's not strictly necessary IMO, though.
