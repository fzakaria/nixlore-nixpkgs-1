From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312.jaxlib-bin: throw on missing gpuSrc
Date: Thu, 05 Sep 2024 22:26:27 +0000
Message-ID: <339879.c2332734498@nixpkgs.nixlore.dev>
In-Reply-To: <339879@nixpkgs.nixlore.dev>
References: <339879@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/339879#issuecomment-2332734498
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think the offenders are users like

```
  passthru.tests = {                                                                                                                                                                                                 
    test_cuda_jaxlibSource = callPackage ./test-cuda.nix {                                                                                                                                                           
      jaxlib = jaxlib.override { cudaSupport = true; };                                                                                                                                                              
    };                                                                                                                                                                                                               
    test_cuda_jaxlibBin = callPackage ./test-cuda.nix {                                                                                                                                                              
      jaxlib = jaxlib-bin.override { cudaSupport = true; };                                                                                                                                                          
    };                                                                                                                                                                                                               
  }; 
```

I think we should default `src` to some placeholder value (like null or "") and set `broken` or limit `platforms` to prevent these tests from being evaluated on darwin
