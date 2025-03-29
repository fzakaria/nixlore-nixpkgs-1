From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] hamrs-pro: init at 2.33.0
Date: Sat, 29 Mar 2025 14:30:59 +0000
Message-ID: <390482.rc2019815314@nixpkgs.nixlore.dev>
In-Reply-To: <390482.rc2001748735@nixpkgs.nixlore.dev>
References: <390482@nixpkgs.nixlore.dev> <390482.rc2001748735@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/390482#discussion_r2019815314
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ha/hamrs-pro/darwin.nix b/pkgs/by-name/ha/hamrs-pro/darwin.nix
> @@ -0,0 +1,40 @@
> [...]
> +        url = "https://hamrs-dist.s3.amazonaws.com/hamrs-pro-${finalAttrs.version}-mac-arm64.dmg";
> +        hash = "sha256-H46z4V9lo+n/pZzna7KIiYxQBqTlZULitQrFEEMFDvo=";
> +      })
> +    else
> +      (fetchurl {
> +        url = "https://hamrs-dist.s3.amazonaws.com/hamrs-pro-${finalAttrs.version}-mac-x64.dmg";
> +        hash = "sha256-KtrXF47AwVAUXYk1Wu2aKMTXENv7q9JBb86Oy+UHQYY=";
> +      });

I agree with @JohnRTitor it would be better to use `throwSystem`.
