From: "mjgallag" <mjgallag@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] crossplane-cli: init at 1.14.3
Date: Thu, 30 Nov 2023 00:27:59 +0000
Message-ID: <265354.rc1410019365@nixpkgs.nixlore.dev>
In-Reply-To: <265354.patch.97d9f6ddeb5c@nixpkgs.nixlore.dev>
References: <265354@nixpkgs.nixlore.dev> <265354.patch.97d9f6ddeb5c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/265354#discussion_r1410019365
X-GitHub-Login: mjgallag
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cr/crossplane-cli/package.nix b/pkgs/by-name/cr/crossplane-cli/package.nix
> @@ -0,0 +1,42 @@
> [...]
> +    "-w"
> +    "-X github.com/crossplane/crossplane/internal/version.version=v${version}"
> +  ];
> +
> +  subPackages = [ "cmd/crank" ];
> +
> +  postInstall = ''
> +    mv $out/bin/crank $out/bin/crossplane-cli

@selfuryon my suggestion is to change the binary name to `crossplane` while leaving `pname` as `crossplane-cli` just as `pname` for Helm is `kubernetes-helm` to avoid conflict with existing `pname` `helm` but binary is still just `helm`. The [Crossplane CLI Command Reference](https://docs.crossplane.io/latest/cli/command-reference/) has binary as `crossplane` in its examples so it would be confusing for users for it to be `crossplane-cli`.
