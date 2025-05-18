From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] k3s: use patched util-linuxMinimal
Date: Sun, 18 May 2025 14:14:17 +0000
Message-ID: <407810.rc2094538302@nixpkgs.nixlore.dev>
In-Reply-To: <407810.rc2094150282@nixpkgs.nixlore.dev>
References: <407810@nixpkgs.nixlore.dev> <407810.rc2094150282@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/407810#discussion_r2094538302
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/cluster/k3s/builder.nix b/pkgs/applications/networking/cluster/k3s/builder.nix
> @@ -331,6 +332,17 @@ let
> [...]
> +
> +  # TODO (#405952): remove this patch. We had to add it to avoid a mass rebuild
> +  # for the 25.05 release. Once the above PR is merged, switch back to plain util-linuxMinimal.
> +  k3sUtilLinux = util-linuxMinimal.overrideAttrs (prev: {
> +    patches =
> +      prev.patches or [ ]
> +      ++ lib.singleton (fetchpatch {
> +        url = "https://github.com/util-linux/util-linux/pull/3479.patch";

Good point. Missed that. We should never point to a pull request in nixpkgs because the hash can get invalidated easily.
