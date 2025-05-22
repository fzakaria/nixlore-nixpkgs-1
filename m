From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] tests.cuda.db: init
Date: Thu, 22 May 2025 01:06:56 +0000
Message-ID: <406740.rc2101430722@nixpkgs.nixlore.dev>
In-Reply-To: <406740.rc2101193428@nixpkgs.nixlore.dev>
References: <406740@nixpkgs.nixlore.dev> <406740.rc2101193428@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/406740#discussion_r2101430722
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/cuda-modules/db/json.nix b/pkgs/development/cuda-modules/db/json.nix
> @@ -0,0 +1,276 @@
> [...]
> +                in
> +                lib.optionals (license != null) [
> +                  {
> +                    ${pname} = mkChooseLonger license;
> +                  }
> +                ];
> +            in
> +            lib.mergeAttrsList (fmapPackages licenseWithPriority);

Originally I was trying to avoid using `mergeAttrsList` too. My hunch is that merging a few big definitions is cheaper than multiple smaller definitions when it comes to `evalModules`
