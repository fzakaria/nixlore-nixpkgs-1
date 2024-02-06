From: "lucasbergman" <lucasbergman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] moneydance: init at 2023.3_5064
Date: Tue, 06 Feb 2024 23:05:22 +0000
Message-ID: <283860.rc1480642365@nixpkgs.nixlore.dev>
In-Reply-To: <283860.rc1478372953@nixpkgs.nixlore.dev>
References: <283860@nixpkgs.nixlore.dev> <283860.rc1478372953@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/283860#discussion_r1480642365
X-GitHub-Login: lucasbergman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mo/moneydance/package.nix b/pkgs/by-name/mo/moneydance/package.nix
> @@ -0,0 +1,58 @@
> [...]
> +
> +  nativeBuildInputs = [ makeWrapper ];
> +  buildInputs = [ jdk openjfx21 ];
> +
> +  dontConfigure = true;
> +  dontUnpack = true;
> +  dontBuild = true;
> +  dontFixup = true;

For this particular kind of package (pure Java), those phases don't do anything in practice, but leaving them doesn't break anything and is only a tiny bit slower. Reverted.
