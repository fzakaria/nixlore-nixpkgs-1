From: "tboerger" <tboerger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kubectl-outdated: init at 0.4.1
Date: Sat, 24 May 2025 23:07:56 +0000
Message-ID: <409712.rc2106009653@nixpkgs.nixlore.dev>
In-Reply-To: <409712.rc2105895645@nixpkgs.nixlore.dev>
References: <409712@nixpkgs.nixlore.dev> <409712.rc2105895645@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/409712#discussion_r2106009653
X-GitHub-Login: tboerger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ku/kubectl-outdated/package.nix b/pkgs/by-name/ku/kubectl-outdated/package.nix
> @@ -0,0 +1,34 @@
> [...]
> +  vendorHash = "sha256-EbLIsOqg4uQB6ER/H05zaFC6sTxCPIQUZUhRgW1i9KQ=";
> +
> +  subPackages = [ "cmd/outdated" ];
> +
> +  postInstall = ''
> +    mv $out/bin/outdated $out/bin/kubectl-outdated
> +  '';
> +

The command does not provide a version subcommand or flag, that's why I haven't integrated the versionCheckHook.
