From: "justinas" <justinas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] jellyfin-ffmpeg: use regular ffmpeg
Date: Tue, 03 Dec 2024 14:27:54 +0000
Message-ID: <354936.c2514719483@nixpkgs.nixlore.dev>
In-Reply-To: <354936@nixpkgs.nixlore.dev>
References: <354936@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354936#issuecomment-2514719483
X-GitHub-Login: justinas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assuming the nixpkgs package is `vpl-gpu-rt`. As nyanmisaka pointed out, that doesn't support my hardware (10th gen CPU, meaning Gen11 iGPU), and I have confirmed that in practice.

As of this PR, the minimum I need to have fully featured HW transcoding (including tonemapping and subtitle burn-in) is:

```nix
{
  hardware.graphics = {
    enable = true;
    extraPackages = with pkgs; [
      intel-media-driver
      intel-media-sdk
      # from 24.05 due to https://github.com/NixOS/nixpkgs/issues/356535
      oldstable.intel-compute-runtime
    ];
  };
}
```
