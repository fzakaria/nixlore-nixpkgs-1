From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] opencl-caps-viewer: init at 1.20
Date: Fri, 20 Jun 2025 12:26:35 +0000
Message-ID: <418314.rc2158845337@nixpkgs.nixlore.dev>
In-Reply-To: <418314.patch.3045fea7110e@nixpkgs.nixlore.dev>
References: <418314@nixpkgs.nixlore.dev> <418314.patch.3045fea7110e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/418314#discussion_r2158845337
X-GitHub-Login: wolfgangwalther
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

platforms = linux + broken = darwin is an odd combination. If it's not available on darwin, I don't think we'd need to mark it as broken there.

So the question is: *Should* this be available on darwin from upstream's side in principal? Then `platforms` should be `unix`. If that's out of question and this will always, ever only be linux - then the broken can go away.
