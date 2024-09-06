From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/19] dotnet: add override mechanism for nuget packages
Date: Fri, 06 Sep 2024 19:22:31 +0000
Message-ID: <339953.rc1747614424@nixpkgs.nixlore.dev>
In-Reply-To: <339953.rc1747225664@nixpkgs.nixlore.dev>
References: <339953@nixpkgs.nixlore.dev> <339953.rc1747225664@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/339953#discussion_r1747614424
X-GitHub-Login: MattSturgeon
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

X11 doesn't exist in Darwin, right? So maybe we should be overriding `meta.platforms` instead of overriding conditionally for Linux?
