From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nuv: init at 3.0.1-beta.2405292059
Date: Sun, 16 Jun 2024 12:21:17 +0000
Message-ID: <316731.rc1641829226@nixpkgs.nixlore.dev>
In-Reply-To: <316731.rc1641263954@nixpkgs.nixlore.dev>
References: <316731@nixpkgs.nixlore.dev> <316731.rc1641263954@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/316731#discussion_r1641829226
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/nu/nuv/package.nix b/pkgs/by-name/nu/nuv/package.nix
> @@ -0,0 +1,68 @@
> [...]
> +  doCheck = false;
> +
> +  postInstall = ''
> +    makeWrapper ${coreutils}/bin/coreutils $out/bin/coreutils
> +    makeWrapper ${kubectl}/bin/kubectl $out/bin/kubectl
> +    makeWrapper ${eksctl}/bin/eksctl $out/bin/eksctl
> +    makeWrapper ${kind}/bin/kind $out/bin/kind
> +    makeWrapper ${k3sup}/bin/k3sup $out/bin/k3sup

Good to hear that it works, just squash the changes into `nuv: init at 3.0.1-beta.2405292059`, and I can merge it
