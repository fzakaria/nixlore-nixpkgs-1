From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] fetchFromGitHub add LFS support & Spacenav updates
Date: Tue, 03 Sep 2024 19:46:05 +0000
Message-ID: <263120.rc1742592771@nixpkgs.nixlore.dev>
In-Reply-To: <263120.patch.d909e89b6d6c@nixpkgs.nixlore.dev>
References: <263120@nixpkgs.nixlore.dev> <263120.patch.d909e89b6d6c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/263120#discussion_r1742592771
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/drivers/spacenavd/default.nix b/pkgs/misc/drivers/spacenavd/default.nix
> @@ -18,6 +18,12 @@ stdenv.mkDerivation rec {
>  
>    makeFlags = [ "CC=${stdenv.cc.targetPrefix}cc" ];
>  
> +  postInstall = ''
> +    install -Dm644 $src/contrib/systemd/spacenavd.service -t $out/lib/systemd/system
> +    substituteInPlace $out/lib/systemd/system/spacenavd.service \
> +      --replace "/usr/local/bin/spacenavd" "$out/bin/spacenavd"

```suggestion
      --replace-fail "/usr/local/bin/spacenavd" "$out/bin/spacenavd"
```
