From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] amazon-ec2-net-utils: init at 2.5.4
Date: Mon, 10 Mar 2025 07:51:36 +0000
Message-ID: <355111.rc1986765327@nixpkgs.nixlore.dev>
In-Reply-To: <355111.patch.a91bb2b5cd20@nixpkgs.nixlore.dev>
References: <355111@nixpkgs.nixlore.dev> <355111.patch.a91bb2b5cd20@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355111#discussion_r1986765327
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/am/amazon-ec2-net-utils/package.nix b/pkgs/by-name/am/amazon-ec2-net-utils/package.nix
> @@ -0,0 +1,116 @@
> [...]
> +      --replace-fail /usr/lib/systemd $out/lib/systemd
> +
> +    for file in udev/*.rules; do
> +      install -D -m 644 -t $out/lib/udev/rules.d "$file"
> +    done
> +
> +    substituteInPlace $out/lib/udev/rules.d/99-vpc-policy-routes.rules \
> +      --replace-fail /usr/bin/systemctl ${systemd}/bin/systemctl

```suggestion
      --replace-fail /usr/bin/systemctl ${lib.getExe' systemd "systemctl"}
```
