From: "Gigahawk" <Gigahawk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wiseunpacker: init at 1.3.3
Date: Fri, 23 Aug 2024 05:38:54 +0000
Message-ID: <336611.rc1728391859@nixpkgs.nixlore.dev>
In-Reply-To: <336611.rc1727968599@nixpkgs.nixlore.dev>
References: <336611@nixpkgs.nixlore.dev> <336611.rc1727968599@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/336611#discussion_r1728391859
X-GitHub-Login: Gigahawk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/archivers/wiseunpacker/default.nix b/pkgs/tools/archivers/wiseunpacker/default.nix
> @@ -0,0 +1,40 @@
> [...]
> +  # Rename to something sensible
> +  postFixup = ''
> +    mv "$out/bin/Test" "$out/bin/WiseUnpacker"
> +  '';
> +
> +  nugetDeps = ./deps.nix;
> +
> +  projectFile = "Test/Test.csproj";

WiseUnpacker is technically a C# library, and comes with a test project that's just a CLI tool which exposes the basic functionality of extracting files out of a Wise packed installer. I don't think it would make sense to use the main project file since it's just a library with no executable.
