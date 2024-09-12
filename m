From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] fetchFromGitHub add LFS support & Spacenav updates
Date: Thu, 12 Sep 2024 08:28:14 +0000
Message-ID: <263120.rc1756388710@nixpkgs.nixlore.dev>
In-Reply-To: <263120.rc1744229150@nixpkgs.nixlore.dev>
References: <263120@nixpkgs.nixlore.dev> <263120.rc1744229150@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/263120#discussion_r1756388710
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/drivers/spacenavd/default.nix b/pkgs/misc/drivers/spacenavd/default.nix
> @@ -1,40 +1,37 @@
> [...]
>  
>    makeFlags = [ "CC=${stdenv.cc.targetPrefix}cc" ];
>  
> +  postInstall = ''
> +    install -Dm644 $src/contrib/systemd/spacenavd.service -t $out/lib/systemd/system
> +    substituteInPlace $out/lib/systemd/system/spacenavd.service \
> +      --replace-fail "/usr/local/bin/spacenavd" "$out/bin/spacenavd"
> +  '';

The upstream service file is now used. Before we had the bare minimum service that starts plus a description.
