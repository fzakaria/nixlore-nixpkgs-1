From: "chrisportela" <chrisportela@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: vllm: cannot serve models using CUDA + NVIDIA 5090
Date: Wed, 18 Jun 2025 15:57:26 +0000
Message-ID: <406675.c2984824409@nixpkgs.nixlore.dev>
In-Reply-To: <406675@nixpkgs.nixlore.dev>
References: <406675@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/406675#issuecomment-2984824409
X-GitHub-Login: chrisportela
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Takes a while to build so running from d9387e7cbe8758047fe017be333cc0c65d07a799 using
```
nix-build --arg config '{ allowUnfree = true; cudaSupport = true; cudaCapabilities = [ "12.0" ]; cudaForwardCompat = false; }' -A python312Packages.vllm .
```

Will report what happens. Let me know if my config is too restrictive. IIUC this simply helps with confirming if things are working faster.
