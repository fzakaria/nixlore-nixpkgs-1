From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cloud-provider-aws: init at 1.28.11
Date: Sun, 22 Nov 2026 09:16:16 +0000
Message-ID: <273001.rc4657487064@nixpkgs.nixlore.dev>
In-Reply-To: <273001.patch.24d741035f6b@nixpkgs.nixlore.dev>
References: <273001@nixpkgs.nixlore.dev> <273001.patch.24d741035f6b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/273001#discussion_r4657487064
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cl/cloud-provider-aws/package.nix b/pkgs/by-name/cl/cloud-provider-aws/package.nix
> @@ -0,0 +1,41 @@
> [...]
> +
> +  ldflags = [
> +    "-s -w -X k8s.io/component-base/version.gitVersion=v${version} -X main.gitVersion=v${version}"
> +  ];
> +
> +  vendorHash = "sha256-ZZ28dx5QZLU4bOOgno0bfsFooa7fR/laIomjEKShKLQ=";
> +
> +  doCheck = false;

```suggestion
  doCheck = false; # require network access
```
?
