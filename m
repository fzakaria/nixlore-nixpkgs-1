From: "thibautbenjamin" <thibautbenjamin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: black/glitchy screen upon boot since https://github.com/NixOS/nixpkgs/pull/279789 with amd+nvidia GPUs in laptop
Date: Mon, 29 Jul 2024 21:42:43 +0000
Message-ID: <330379.c2257060907@nixpkgs.nixlore.dev>
In-Reply-To: <330379@nixpkgs.nixlore.dev>
References: <330379@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/330379#issuecomment-2257060907
X-GitHub-Login: thibautbenjamin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't think this is the same issue, since it persists even without gdm.

Also, I did a kernel rebuild reverting the fix, and it works now.
I have this in my config:
```
  boot = {
    kernelPatches = [ {
      name = "edid-loader-fix-config";
      patch = null;
      extraConfig = ''
                  FW_LOADER m
                  '';
    } ];
  };
```
and it fixes my issue. 

This is not the best solution as it forces me to rebuild the kernel, but I can do with it as a temporary fix. Still happy to help on any report or feedback I can provide
