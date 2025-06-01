From: "mksafavi" <mksafavi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rocmPackages.hiprt: init at 2.5.a21e075.3
Date: Sun, 01 Jun 2025 12:18:01 +0000
Message-ID: <411736.c2927131958@nixpkgs.nixlore.dev>
In-Reply-To: <411736@nixpkgs.nixlore.dev>
References: <411736@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/411736#issuecomment-2927131958
X-GitHub-Login: mksafavi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > So far I got it to compile but I don't know how to test it.
> 
> I don't have a desktop system with AMD to test right now, my cards are in headless boxes for ML.
> 
> Maybe the reporter of #407646 can help test?

Blender-hip is still broken (https://github.com/NixOS/nixpkgs/pull/410748) for me so I can't check it with that.

So I thought maybe I should try running some of the hiprt examples with this: https://github.com/GPUOpen-LibrariesAndSDKs/HIPRTSDK 

HIPRT build puts the library files in $out/bin. I moved them to $out/lib in postInstall.
With that change, I can compile the HIPRTSDK examples. 
But I get a runtime error:
```
❯ ./dist/bin/Debug/03_custom_intersection64D
Orochi error: '�E' on line 66  in '../common/TutorialBase.cpp'.
```
```
❯ ./dist/bin/Debug/00_context_creation64D 
Orochi error: 'mv��' on line 29  in '../00_context_creation/main.cpp'
```
