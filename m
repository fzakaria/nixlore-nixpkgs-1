From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: wyoming.faster-whisper NixOS Module CUDA acceleration not working.
Date: Sun, 29 Oct 2023 22:31:23 +0000
Message-ID: <264209.c1784248773@nixpkgs.nixlore.dev>
In-Reply-To: <264209@nixpkgs.nixlore.dev>
References: <264209@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/264209#issuecomment-1784248773
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi @techyporcupine! Just to clarify, you only need `cudaPackages.*` in your `systemPackages` (or in your `mkShell`'s `buildInputs`) if you're setting up a development environment to write cuda programs. If you only want to use packages with cuda support enabled, you just use them directly (e.g. `systemPackages = [ colmapWithCuda ]`), no need to add `cudaPackages` anywhere manually. If you want to enable cuda in every package that supports it, you can set `nixpkgs.config.cudaSupport = true` in your `configuration.nix` (nb: this triggers a _massive_ rebuild). Instead of adding `linuxPackages`, you want to use `config.boot.kernelPackages` (this way if you switch e.g. `linuxPackages` -> `linuxPackages_zen`, you'd be still using `nvidia_x11` for the correct kernel), but also instead of `config.boot.kernelPackages` you can take `config.hardware.opengl.package` (keeps working if you switch e.g. `nvidia_x11` -> `nvidia_x11_beta`)

Sorry we didn't get this documented yet
