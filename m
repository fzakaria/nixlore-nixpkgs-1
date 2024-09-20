From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] opencv: misc cleanups; fix CUDA build
Date: Fri, 20 Sep 2024 02:00:45 +0000
Message-ID: <339619.rc1767820073@nixpkgs.nixlore.dev>
In-Reply-To: <339619.patch.7edb29bd29dc@nixpkgs.nixlore.dev>
References: <339619@nixpkgs.nixlore.dev> <339619.patch.7edb29bd29dc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/339619#discussion_r1767820073
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/cuda-packages.nix b/pkgs/top-level/cuda-packages.nix
> @@ -81,6 +83,45 @@ let
> [...]
> +    tests =
> +      let
> +        bools = [
> +          true
> +          false
> +        ];
> +        configs = attrsets.genAttrs [
> +          "openCVFirst"

replacing this with `order = [ ["opencv" "torch"] ["torch" "opencv"] ]` might allow further unnesting in `builder` below, but honestly I expect this to be modified and moved around more than once in the future so it really is ok to merge?
