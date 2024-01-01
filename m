From: "emilylange" <emilylange@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] diffoci: Add version literal and shell completions
Date: Mon, 01 Jan 2024 02:34:16 +0000
Message-ID: <263801.rc1438951751@nixpkgs.nixlore.dev>
In-Reply-To: <263801.patch.198c47dd90a3@nixpkgs.nixlore.dev>
References: <263801@nixpkgs.nixlore.dev> <263801.patch.198c47dd90a3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/263801#discussion_r1438951751
X-GitHub-Login: emilylange
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/diffoci/default.nix b/pkgs/tools/misc/diffoci/default.nix
> @@ -16,12 +19,30 @@ buildGoModule rec {
>  
>    vendorHash = "sha256-18rsa91PiqZv70EK3K6K1l6N2mIpoVpkX29amKCo5cg=";
>  
> -  ldflags = [ "-s" "-w" ];
> +  ldflags = [
> +    "-s"
> +    "-w"
> +    "-X=github.com/reproducible-containers/${pname}/cmd/${pname}/version.Version=v${version}"

```suggestion
    "-X=github.com/reproducible-containers/diffoci/cmd/diffoci/version.Version=v${version}"
```

See https://github.com/nix-community/nixpkgs-lint/issues/21#issuecomment-1617442720
