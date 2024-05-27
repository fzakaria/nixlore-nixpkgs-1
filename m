From: "pcboy" <pcboy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] dssat: init at 4.8.2.12
Date: Mon, 27 May 2024 14:34:36 +0000
Message-ID: <315025.c2133610004@nixpkgs.nixlore.dev>
In-Reply-To: <315025@nixpkgs.nixlore.dev>
References: <315025@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/315025#issuecomment-2133610004
X-GitHub-Login: pcboy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> one thing i noticed is all the files are installed into bin which seems undesirable

Yes I completely agree. Thing is this software is super old and working in strange ways, it's extremely sensitive to where the files are.  
I tried to put the files in the `$out/shared` folder and originally it failed, but after changing `pname = "dssat47"` to `name = "dssat47"` it works... which is really strange.

When I have `pname = "dssat47"`, for instance it gives:

```
 File not found. Please check file name or create file.                          
File: ///nix/store/38zb9hx0mz0n051h26x57cl8   Line:     0   Error key: CO2VAL

Additional information may be available in WARNING.OUT file.
```

The WARNING.OUT file contains:

```
 CO2 input file does not exist or has invalid format.                          
///nix/store/38zb9hx0mz0n051h26x57cl8qkb2ik7a-dssat47-4.7.5.42/bin/Standard/CO
 Line number    0                                                              
 Program will stop.                                                            

 CO2VAL  YEAR DOY = 2022 125
 File not found. Please check file name or create file.                        
 File: ///nix/store/zry2zmdnndm44ci05arvnfcn                                   
    Line:     0                                                                
    Error key: CO2VAL                                                          
 Simulations terminated.           
```

but it works fine when I have `name = "dssat47"` in my package... It seems that there is an issue with the resulting path being too long maybe? :thinking: 
 
I put the MR as draft until I investigate more.

I also added the platforms as required.
