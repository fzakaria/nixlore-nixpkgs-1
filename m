From: "rorosen" <rorosen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kata-runtime: init at 3.7.0
Date: Fri, 16 Aug 2024 11:19:12 +0000
Message-ID: <334274.rc1719711607@nixpkgs.nixlore.dev>
In-Reply-To: <334274.patch.4a8caa04a807@nixpkgs.nixlore.dev>
References: <334274@nixpkgs.nixlore.dev> <334274.patch.4a8caa04a807@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/334274#discussion_r1719711607
X-GitHub-Login: rorosen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ka/kata-runtime/package.nix b/pkgs/by-name/ka/kata-runtime/package.nix
> @@ -0,0 +1,111 @@
> [...]
> +
> +  dontConfigure = true;
> +
> +  makeFlags = [
> +    "PREFIX=${placeholder "out"}"
> +    "DEFAULT_HYPERVISOR=qemu"
> +    "HYPERVISORS=qemu"
> +    "QEMUPATH=${qemu_kvm}/bin/qemu-system-x86_64"

Do we need to differentiate between `x86_64` and `aarch64` here as well?
