From: "novahahn" <novahahn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] extract_otp_secrets: init at 2.11.0 + dependencies
Date: Fri, 08 Aug 2025 23:53:19 +0000
Message-ID: <423777.rc2264139910@nixpkgs.nixlore.dev>
In-Reply-To: <423777.patch.5638c458ef84@nixpkgs.nixlore.dev>
References: <423777@nixpkgs.nixlore.dev> <423777.patch.5638c458ef84@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/423777#discussion_r2264139910
X-GitHub-Login: novahahn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ex/extract_otp_secrets/package.nix b/pkgs/by-name/ex/extract_otp_secrets/package.nix
> @@ -0,0 +1,93 @@
> [...]
> +  python3Packages,
> +}:
> +
> +let
> +  pyPkgs = python3Packages.overrideScope (
> +    self: super: {
> +      opencv4 = super.opencv4.override {
> +        enableGtk3 = true;

I suspect that this is not necessary (or even harmful) on darwin but cannot test it myself.
