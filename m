From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] runInLinuxVM: fix for structured attrs
Date: Sun, 24 Nov 2024 10:14:38 +0000
Message-ID: <354535.c2495919987@nixpkgs.nixlore.dev>
In-Reply-To: <354535@nixpkgs.nixlore.dev>
References: <354535@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354535#issuecomment-2495919987
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> `appimage.tests.image-hello-cowsay` breaks after this commit, as `$out` is no longer occupied by `runInLinuxVM` during `preVM`, and the `rm "$out"` line fails.

I am seeing this failure when building `apptainer.tests.image-hello-cowsay`:

```
mounting Nix store...
mounting host's build directory...
starting stage 2 (/nix/store/wmp357hsbipw1hv71q39l24aj50llvnj-vm-run-stage2)
rmdir: failed to remove '/nix/store/7nwhbfr8kvc6rvhbq0xzx2xnz4d9przd-apptainer-image-hello-cowsay.sif': No such file or directory
```

This doesn't look like "$out is empty".
