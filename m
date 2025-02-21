From: "bengsparks" <bengsparks@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.wgpu-py: init at 0.21.1
Date: Fri, 21 Feb 2025 02:03:07 +0000
Message-ID: <383803.c2673169957@nixpkgs.nixlore.dev>
In-Reply-To: <383803@nixpkgs.nixlore.dev>
References: <383803@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/383803#issuecomment-2673169957
X-GitHub-Login: bengsparks
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The failure occurs at test time, solely on linux platforms.
```py
wgpu/utils/device.py:15: in get_default_device
adapter = wgpu.gpu.request_adapter_sync(power_preference="high-performance")
>           raise RuntimeError(error)
E           RuntimeError: Request adapter failed (1): Validation Error
E           
E           Caused by:
E             No suitable adapter found
```
Could someone with a real linux machine build the package successfully? Just to demonstrate if this is an emulation issue?
Upon having successfully built the package, you should be able to produce the attached image by running the `wgpu-py/examples/triangle.py` example.

https://github.com/user-attachments/assets/67e4ba8d-f17a-4344-95f4-d91187b4d69b

I used the following dev-shell:
```nix
pkgs.mkShellNoCC {
  packages = with pkgs; [
    (python3.withPackages (
      p: [ p.wgpu-py ] ++ p.wgpu-py.optional-dependencies.glfw
    ))
  ];
}
```
Addendum: it appears ofborgs's `passthru.tests` on `x86_64-darwin` has failed for a similar reason, despite passing locally on my darwin system.
