From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] otb: fix build for unstable branch
Date: Tue, 11 Mar 2025 16:11:05 +0000
Message-ID: <383071.rc1989655131@nixpkgs.nixlore.dev>
In-Reply-To: <383071.patch.ed7f817ad0f3@nixpkgs.nixlore.dev>
References: <383071@nixpkgs.nixlore.dev> <383071.patch.ed7f817ad0f3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/383071#discussion_r1989655131
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ot/otb/package.nix b/pkgs/by-name/ot/otb/package.nix
> @@ -18,39 +23,190 @@
> [...]
> +      })
> +    ];
> +
> +    cmakeFlags = oldArgs.cmakeFlags or [ ] ++ [
> +      (lib.cmakeBool "ITK_USE_SYSTEM_EIGEN" true)
> +
> +      # turn off all the itk modules from nixpkgs
> +      (lib.cmakeBool "ITK_USE_SYSTEM_GDCM" false)

Maybe next step refactoring-wise is to figure out whether all of these are really necessary
