From: "jchv" <jchv@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] smtp4dev: init at 3.3.4
Date: Sat, 06 Apr 2024 13:08:36 +0000
Message-ID: <301010.rc1554584423@nixpkgs.nixlore.dev>
In-Reply-To: <301010.rc1554479651@nixpkgs.nixlore.dev>
References: <301010@nixpkgs.nixlore.dev> <301010.rc1554479651@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/301010#discussion_r1554584423
X-GitHub-Login: jchv
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sm/smtp4dev/package.nix b/pkgs/by-name/sm/smtp4dev/package.nix
> @@ -0,0 +1,59 @@
> [...]
> +
> +  projectFile = [ "smtp4dev.sln" ];
> +  nugetDeps = ./deps.nix;
> +
> +  executables = [ "Rnwood.Smtp4dev" ];
> +
> +  patchPhase = ''
> +    substituteInPlace Rnwood.Smtp4dev/Rnwood.Smtp4dev.csproj  --replace '$(SkipClientApp)' 'true'

The `patchelf` thing was my own fault, indeed because of using a self-contained build, and I was using a self-contained build because I ran into issues due to using the incorrect runtime; You've correctly used an ASP.NET Core runtime, so it worked in your derivation as expected.

I've updated my PR, it is now probably as clean as it possibly can be.

https://github.com/NixOS/nixpkgs/pull/301954/files

(The SLOC is similar, but that's mainly because I'm using the new nixfmt-rfc-style formatter, it's definitely a bit smaller in terms of raw code due to not needing the `postInstall` and `patchPhase` bits at all.)
