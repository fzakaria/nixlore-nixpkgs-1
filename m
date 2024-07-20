From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] koboldcpp: interface backport and small fixes
Date: Sat, 20 Jul 2024 16:32:38 +0000
Message-ID: <328413.rc1685490918@nixpkgs.nixlore.dev>
In-Reply-To: <328413.patch.e04cfef69159@nixpkgs.nixlore.dev>
References: <328413@nixpkgs.nixlore.dev> <328413.patch.e04cfef69159@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/328413#discussion_r1685490918
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ko/koboldcpp/package.nix b/pkgs/by-name/ko/koboldcpp/package.nix
> @@ -31,15 +32,23 @@
> [...]
>      --prefix LD_LIBRARY_PATH: "${lib.makeLibraryPath [ addDriverRunpath.driverLink ]}"
>    '';
>  
> +  darwinFrameworks =
> +    if (stdenv.isDarwin && stdenv.isx86_64) then
> +      darwin.apple_sdk.frameworks
> +    else
> +      darwin.apple_sdk_11_0.frameworks;

Yet again I'm getting flashbacks with this, I feel like `darwin.apple_sdk.frameworks` already contains a similar logic...
