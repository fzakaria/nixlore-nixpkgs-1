From: "camcalaquian" <camcalaquian@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] ory-hydra: init at 2.3.0
Date: Thu, 06 Mar 2025 13:35:05 +0000
Message-ID: <387533.rc1983366823@nixpkgs.nixlore.dev>
In-Reply-To: <387533.rc1983096038@nixpkgs.nixlore.dev>
References: <387533@nixpkgs.nixlore.dev> <387533.rc1983096038@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/387533#discussion_r1983366823
X-GitHub-Login: camcalaquian
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/or/ory-hydra/package.nix b/pkgs/by-name/or/ory-hydra/package.nix
> @@ -0,0 +1,36 @@
> [...]
> +  subPackages = [ "." ];
> +
> +  # Pass versioning information via ldflags
> +  ldflags = [
> +    "-s"
> +    "-w"
> +    "-X github.com/ory/hydra/v2/driver/config.Version=${version}"
> +    "-X github.com/ory/hydra/v2/driver/config.Commit=${commit}"

I had to use src.rev instead of src.tag
