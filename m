From: "0xda157" <0xda157@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ec2-instance-selector: init at 3.1.1
Date: Sun, 11 May 2025 00:08:41 +0000
Message-ID: <405319.rc2083356151@nixpkgs.nixlore.dev>
In-Reply-To: <405319.patch.53d9e997d491@nixpkgs.nixlore.dev>
References: <405319@nixpkgs.nixlore.dev> <405319.patch.53d9e997d491@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/405319#discussion_r2083356151
X-GitHub-Login: 0xda157
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ec/ec2-instance-selector/package.nix b/pkgs/by-name/ec/ec2-instance-selector/package.nix
> @@ -0,0 +1,39 @@
> [...]
> +    "-s"
> +    "-w"
> +    "-X=main.versionID=${finalAttrs.version}"
> +    "-X=github.com/aws/amazon-ec2-instance-selector/v3/pkg/selector.versionID=${finalAttrs.version}"
> +  ];
> +
> +  postInstall = ''
> +    mv $out/bin/cmd $out/bin/ec2-instance-selector

```suggestion
    rm $out/bin/readme-test
    mv $out/bin/cmd $out/bin/ec2-instance-selector
```
