From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] prometheus-tibber-exporter: init at 3.10.0
Date: Fri, 28 Mar 2025 07:23:19 +0000
Message-ID: <393912.rc2018052220@nixpkgs.nixlore.dev>
In-Reply-To: <393912.patch.d9ef5c53e38b@nixpkgs.nixlore.dev>
References: <393912@nixpkgs.nixlore.dev> <393912.patch.d9ef5c53e38b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/393912#discussion_r2018052220
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pr/prometheus-tibber-exporter/package.nix b/pkgs/by-name/pr/prometheus-tibber-exporter/package.nix
> @@ -0,0 +1,49 @@
> [...]
> +
> +  vendorHash = "sha256-JTJTapsqBj0FO2Gcx8O1eWJf9hMbeWzjtO0HYcDdzQo=";
> +
> +  ldflags = [
> +    "-s"
> +    "-w"
> +    "-X github.com/prometheus/common/version.Version=${finalAttrs.version}"
> +    "-X github.com/prometheus/common/version.Revision=${finalAttrs.src.tag}"

Shouldn't you use `finalAttrs.src.rev`? Is it working?
