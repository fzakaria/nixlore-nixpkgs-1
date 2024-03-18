From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Pytorch: pytorch uses unsupported versions of cuDNN
Date: Mon, 18 Mar 2024 13:59:29 +0000
Message-ID: <294111.c2003996301@nixpkgs.nixlore.dev>
In-Reply-To: <294111@nixpkgs.nixlore.dev>
References: <294111@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/294111#issuecomment-2003996301
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@tvpdt and can you confirm that the error disappears if you rebuild the world with

```nix
final: prev: {
  cudaPackages = prev.cudaPackages.overrideScope (cu-fi: cu-pre: {
    cudnn = cu-fi.cudnn_xx_yy; # Whatever is "supported" by pytorch; use .overrideAttrs to provide a different `src` if the particular release isn't packaged
  });
}
```
