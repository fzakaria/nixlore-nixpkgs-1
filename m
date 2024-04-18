From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/15] cuda-modules: apply lessons learned from cross-compilation attempts
Date: Thu, 18 Apr 2024 10:37:05 +0000
Message-ID: <301416.rc1570460298@nixpkgs.nixlore.dev>
In-Reply-To: <301416.rc1552472790@nixpkgs.nixlore.dev>
References: <301416@nixpkgs.nixlore.dev> <301416.rc1552472790@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/301416#discussion_r1570460298
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/cuda-modules/generic-builders/multiplex.nix b/pkgs/development/cuda-modules/generic-builders/multiplex.nix
> @@ -3,7 +3,9 @@
>    lib,
>    cudaVersion,
>    flags,
> -  hostPlatform,
> +  # NOTE: We would use backendStdenv to get the hostPlatform, but it's not available in the callPackage context
> +  # we're using to call this file.

I see that we were already doing this on master. Let's just shorten the comments:

- Instead of "not available in callPackage", "called by pkgs.callPackage"
- Clarify that this is an exceptional situation
