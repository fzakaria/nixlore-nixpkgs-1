From: "pluiedev" <pluiedev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] google-alloydb-auth-proxy: init at 1.11.3
Date: Thu, 21 Nov 2024 18:35:58 +0000
Message-ID: <357420.rc1852665664@nixpkgs.nixlore.dev>
In-Reply-To: <357420.patch.93382b5e83e7@nixpkgs.nixlore.dev>
References: <357420@nixpkgs.nixlore.dev> <357420.patch.93382b5e83e7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/357420#discussion_r1852665664
X-GitHub-Login: pluiedev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/go/google-alloydb-auth-proxy/package.nix b/pkgs/by-name/go/google-alloydb-auth-proxy/package.nix
> @@ -0,0 +1,41 @@
> [...]
> +buildGoModule rec {
> +  pname = "google-alloydb-auth-proxy";
> +  version = "1.11.3";
> +
> +  src = fetchFromGitHub {
> +    owner = "GoogleCloudPlatform";
> +    repo = "alloydb-auth-proxy";
> +    rev = "v${version}";

Prefix tags with refs/tags/ to avoid conflict with branch names
```suggestion
    rev = "refs/tags/v${version}";
```
