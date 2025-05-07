From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cudaPackages: name and consolidate use of fixups pattern
Date: Wed, 07 May 2025 20:32:26 +0000
Message-ID: <404973.rc2078449105@nixpkgs.nixlore.dev>
In-Reply-To: <404973.rc2078390336@nixpkgs.nixlore.dev>
References: <404973@nixpkgs.nixlore.dev> <404973.rc2078390336@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/404973#discussion_r2078449105
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/cuda-modules/fixups/default.nix b/pkgs/development/cuda-modules/fixups/default.nix
> @@ -0,0 +1,40 @@
> [...]
> +in
> +foldlAttrs (
> +  acc: fileName: fileType:
> +  acc
> +  // optionalAttrs (fileType == "directory") {
> +    ${fileName} = mkFixups (./. + "/${fileName}");
> +  }
> +) { } (readDir ./.)

Ah, I completely missed that you're building a (well, flat) tree of Path's, not of results of `callPackage`. This bit is good then: I think it's `packagesFromDirectoryRecursive` and TVL's `readTree` that need to be (abandoned and) rewritten to separate the capture of the tree from the auto-calling.

However, I'm still skeptical about reflecting the layout of the manifests: I'd just make this a single flat `pkgs/development/cuda-modules/overrides`. This would clearly suggest: if you want to modify the behaviour of `cudaPackages.${name}`, add/edit `overrides/${name}.nix`

> These fixups need to be callPackage'd by the final CUDA package set scope.

Is that a problem?
