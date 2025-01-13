From: "rhelmot" <rhelmot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libcap: use correct cross golang cross compiler
Date: Mon, 13 Jan 2025 22:42:04 +0000
Message-ID: <373364.c2588377887@nixpkgs.nixlore.dev>
In-Reply-To: <373364@nixpkgs.nixlore.dev>
References: <373364@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/373364#issuecomment-2588377887
X-GitHub-Login: rhelmot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I specifed in the original post that I was building out of pkgsCross.whatever.buildPackages.

```
nix-repl> pkgsCross.aarch64-multiplatform.buildPackages.libcap.makeFlags                                                       
[                                                              
  "lib=lib"                                                    
  "PAM_CAP=yes"                                                
  "BUILD_CC=$(CC_FOR_BUILD)"                                   
  "CC:=$(CC)"                                                  
  "CROSS_COMPILE="                                             
  "GOLANG=yes"                                                 
  "GOCACHE=\${TMPDIR}/go-cache"                                
  "GOFLAGS=-trimpath"                                          
  "GOARCH=arm64"                                               
  "GOOS=linux"                                                 
]
```

This (x86_64-linux builder on staging as of last night, 3f9a94303c5908c64b39817fc8a19dc2812182c2) is definitely wrong.
