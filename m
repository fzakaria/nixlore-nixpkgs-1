From: "errnoh" <errnoh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ZLUDA: init at 3
Date: Tue, 05 Mar 2024 14:26:16 +0000
Message-ID: <288644.c1978895068@nixpkgs.nixlore.dev>
In-Reply-To: <288644@nixpkgs.nixlore.dev>
References: <288644@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/288644#issuecomment-1978895068
X-GitHub-Login: errnoh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Though those should be all .so files and missing ones are just symlinks (apart from .d files but I'd assume those aren't necessary). I'll check if not having the symlinks is the only remaining issue

EDIT: yup, that's it. After creating those symlinks it works:
```
LD_LIBRARY_PATH="$PWD/result/lib:$LD_LIBRARY_PATH" /nix/store/6nx3cp9h0pkjvyg2rh4cnrpn7yp7inr7-cuda_demo_suite-12.2.140/demo_suite/vectorAdd 
[Vector addition of 50000 elements]
Copy input data from the host memory to the CUDA device
CUDA kernel launch with 196 blocks of 256 threads
Copy output data from the CUDA device to the host memory
Test PASSED
Done
```

So remaining question is: what's causing the symlinks not to be created automatically. I'd prefer not adding those manually in nix package if possible.
