From: "corngood" <corngood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/19] dotnet: add override mechanism for nuget packages
Date: Fri, 06 Sep 2024 19:31:26 +0000
Message-ID: <339953.rc1747623516@nixpkgs.nixlore.dev>
In-Reply-To: <339953.rc1747225664@nixpkgs.nixlore.dev>
References: <339953@nixpkgs.nixlore.dev> <339953.rc1747225664@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/339953#discussion_r1747623516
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

Because the nuget dependencies aren't platform specific (yet), they need to be pulled in on all platforms.

And those libs actually do exist on darwin.  There's no reason avalonia couldn't connect to an X11 server on darwin.  I don't think it actually would in practice, because it probably has platform specific init code and just does native mac stuff.

I think the most sensible thing to do for now is just `!stdenv.isDarwin`.  We could also filter the input libs by platform.  The only platform I can imagine this being relevant to in the near future is freebsd.
