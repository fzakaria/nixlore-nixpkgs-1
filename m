From: "jchv" <jchv@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] smtp4dev: init at 3.3.4
Date: Sat, 06 Apr 2024 01:50:14 +0000
Message-ID: <301010.rc1554480973@nixpkgs.nixlore.dev>
In-Reply-To: <301010.rc1554479651@nixpkgs.nixlore.dev>
References: <301010@nixpkgs.nixlore.dev> <301010.rc1554479651@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/301010#discussion_r1554480973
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

(Note: I'm actually not sure which of those `nativeBuildInputs` are strictly necessary. I thought I wound up needing gyp + a C compiler, thus `nodejs.python` for gyp and `gcc`, but it might be worth checking to make sure that's actually the case.)
