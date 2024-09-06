From: "corngood" <corngood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/19] dotnet: add override mechanism for nuget packages
Date: Fri, 06 Sep 2024 14:33:27 +0000
Message-ID: <339953.rc1747225664@nixpkgs.nixlore.dev>
In-Reply-To: <339953.patch.e6c700ed11f9@nixpkgs.nixlore.dev>
References: <339953@nixpkgs.nixlore.dev> <339953.patch.e6c700ed11f9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/339953#discussion_r1747225664
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/dotnet/fetch-nupkg/overrides.nix b/pkgs/build-support/dotnet/fetch-nupkg/overrides.nix
> @@ -0,0 +1,49 @@
> [...]
> +  #     buildInputs = old.buildInputs or [ ] ++ [ hello ];
> +  #   });
> +
> +  "Avalonia.X11" =
> +    package:
> +    package.overrideAttrs (
> +      old:
> +      lib.optionalAttrs stdenv.isLinux {

Maybe this shouldn't be limited to linux...
