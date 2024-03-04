From: "lfdominguez" <lfdominguez@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zed-editor: init at 0.129.1
Date: Mon, 04 Mar 2024 11:15:45 +0000
Message-ID: <284010.c1976347482@nixpkgs.nixlore.dev>
In-Reply-To: <284010@nixpkgs.nixlore.dev>
References: <284010@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/284010#issuecomment-1976347482
X-GitHub-Login: lfdominguez
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Need to set this on the derivation:
```nix
postFixup = ''
  patchelf --add-rpath ${ pkgs.vulkan-loader }/lib $out/bin/*
'';
```
If not set this, on my machine Zed not found `libvulkan.so` at runtime.
