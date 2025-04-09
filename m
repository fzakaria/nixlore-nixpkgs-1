From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] emcee: init at 0.4.5
Date: Wed, 09 Apr 2025 07:12:55 +0000
Message-ID: <395075.rc2034639949@nixpkgs.nixlore.dev>
In-Reply-To: <395075.rc2023686481@nixpkgs.nixlore.dev>
References: <395075@nixpkgs.nixlore.dev> <395075.rc2023686481@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/395075#discussion_r2034639949
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/em/emcee/package.nix b/pkgs/by-name/em/emcee/package.nix
> @@ -0,0 +1,38 @@
> [...]
> +    owner = "loopwork-ai";
> +    repo = "emcee";
> +    tag = "v${finalAttrs.version}";
> +    hash = "sha256-qiH9Om1ChuMpU3CFQkOdJj1uITSI7hojRtXkRF9GSC0=";
> +  };
> +
> +  vendorHash = "sha256-TU6Z06b+ZkiaK2ArNKIhHMwBludThpSo4RLZO/sirK4=";
> +

Try
```nix
  ldflags = [
    "-X main.Version=${finalAttrs.version}"
  ];
```
https://github.com/loopwork-ai/emcee/blob/c4e9f0e91b380071eb6211fd3ed49db2d5806813/.goreleaser.yaml#L48
