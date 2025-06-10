From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vt-cli: 1.0.1 -> 1.1.1
Date: Tue, 10 Jun 2025 17:18:54 +0000
Message-ID: <415030.rc2138409700@nixpkgs.nixlore.dev>
In-Reply-To: <415030.patch.433d74560220@nixpkgs.nixlore.dev>
References: <415030@nixpkgs.nixlore.dev> <415030.patch.433d74560220@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/415030#discussion_r2138409700
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/vt/vt-cli/package.nix b/pkgs/by-name/vt/vt-cli/package.nix
> @@ -2,33 +2,34 @@
> [...]
> -  ldflags = [
> -    "-X github.com/VirusTotal/vt-cli/cmd.Version=${version}"
> -  ];
> +  ldflags = [ "-X github.com/VirusTotal/vt-cli/cmd.Version=${finalAttrs.version}" ];
>  
>    subPackages = [ "vt" ];
>  
> +  passthru.updateScript = nix-update-script { };

Do we actually need the updateScript? @r-ryantm can update packages without explicit update scripts.
