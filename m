From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cudaPackages_{10*,11*}: warn about upcoming removal
Date: Sun, 15 Sep 2024 22:23:09 +0000
Message-ID: <342112.rc1760362851@nixpkgs.nixlore.dev>
In-Reply-To: <342112.rc1760263389@nixpkgs.nixlore.dev>
References: <342112@nixpkgs.nixlore.dev> <342112.rc1760263389@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/342112#discussion_r1760362851
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/cuda-packages.nix b/pkgs/top-level/cuda-packages.nix
> @@ -123,4 +123,6 @@ let
>      fixedPoints.extends composedExtension passthruFunction
>    );
>  in
> -cudaPackages
> +lib.warnIf (lib.versionOlder cudaVersion "12.0" && config.allowAliases)

> I see. I must say I couldn't find any explicit information about gcc11's projected end of life, but I agree we don't need to support it any longer than upstream does.

Yes, unfortunately I couldn’t find a canonical place where the policy is written down. But looking at the pages for each version (e.g. [GCC 10](https://gcc.gnu.org/gcc-10/)) and poking at the Wayback Machine, the pattern is that the last minor release comes out after ~3 years, around the time of a new major release, and it’s marked as unsupported at the same time.

> Regarding users of cuda11, I'm afraid we (I) were rather hasty about discarding e.g. 1<=torch<2 which is used by a substantial amount of research code, and I don't think one could easily build it against cuda12.

I see; so this is about out‐of‐tree users that are manually repackaging unsupported versions of PyTorch? Since, as you said, the stack is quite stable and security is not of paramount concern, would these users be decently served by simply continuing to use old Nixpkgs versions that retain CUDA 11.x until they no longer need those versions of PyTorch? There’s still most of a year to go before the first version that would drop it will be released, and if updates aren’t necessary then the Nixpkgs versions going out of support shouldn’t be a huge deal.

> Regarding tensorflow... nobody wants to deal with bazel

Sounds like a challenge :) I’d hope that it’s as simple as just giving it a higher version, if the current TensorFlow releases are supposed to support them anyway, but build systems always contain wonderful new surprises. If me fumbling around trying to get that to work would help with this PR I’m happy to give it a shot.
