From: "andrewgigena" <andrewgigena@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] opencl-caps-viewer: init at 1.20
Date: Fri, 20 Jun 2025 12:39:28 +0000
Message-ID: <418314.rc2158868794@nixpkgs.nixlore.dev>
In-Reply-To: <418314.rc2158845337@nixpkgs.nixlore.dev>
References: <418314@nixpkgs.nixlore.dev> <418314.rc2158845337@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/418314#discussion_r2158868794
X-GitHub-Login: andrewgigena
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/op/opencl-caps-viewer/package.nix b/pkgs/by-name/op/opencl-caps-viewer/package.nix
> @@ -0,0 +1,74 @@
> [...]
> +      The hardware reports can be submitted to a public online database that allows comparing different devices, browsing available features, extensions, formats, etc.
> +    '';
> +    homepage = "https://opencl.gpuinfo.org/";
> +    platforms = lib.platforms.linux;
> +    license = lib.licenses.gpl2Only;
> +    maintainers = with lib.maintainers; [ andrewgigena ];
> +    changelog = "https://github.com/SaschaWillems/OpenCLCapsViewer/releases/tag/${finalAttrs.version}";
> +    broken = stdenv.hostPlatform.isDarwin;

As far as I’ve read in the upstream documentation, the application is only available on Windows, Linux, and Android. I initially based this derivation on `vulkan-caps-viewer` one which indeed have an macOS port. I will remove that line as suggested.
