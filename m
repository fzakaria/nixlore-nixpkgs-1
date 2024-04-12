From: "FabianRig" <FabianRig@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] technitium-dns-server: build from source instead of binary
Date: Fri, 12 Apr 2024 07:52:35 +0000
Message-ID: <301739.rc1562171233@nixpkgs.nixlore.dev>
In-Reply-To: <301739.rc1562103751@nixpkgs.nixlore.dev>
References: <301739@nixpkgs.nixlore.dev> <301739.rc1562103751@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/301739#discussion_r1562171233
X-GitHub-Login: FabianRig
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/te/technitium-dns-server/package.nix b/pkgs/by-name/te/technitium-dns-server/package.nix
> @@ -1,39 +1,60 @@
> [...]
> +      rev = version;
> +      hash = "sha256-FNCZH8LZXYyrz5SRIV8P7MruN+t6Qvl96Aa73q3InMI=";
> +      name = "${pname}-${version}";
> +    };
> +
> +    dotnet-sdk = dotnetCorePackages.sdk_8_0;
> +
> +    nugetDeps = ./library-nuget-deps.nix;

As far as I understand, nugetDeps is mandatory and may not be null (https://nixos.org/manual/nixpkgs/stable/#packaging-a-dotnet-application).

When writing the PR, I had a look at other dotnet-modules and there is always (?) a deps.nix. It might be empty (for example https://github.com/NixOS/nixpkgs/tree/83a67322b1084c68c09fbc1f1e608073ec2c594a/pkgs/applications/audio/famistudio). 

As I assume that it's not possible to remove nugetDeps, I'd prefer an "empty" file and not a derivation.
