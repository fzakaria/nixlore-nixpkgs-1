From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cup-docker{,-noserver}: init at 3.4.0
Date: Thu, 10 Jul 2025 12:27:14 +0000
Message-ID: <412710.rc2197587911@nixpkgs.nixlore.dev>
In-Reply-To: <412710.rc2196302440@nixpkgs.nixlore.dev>
References: <412710@nixpkgs.nixlore.dev> <412710.rc2196302440@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/412710#discussion_r2197587911
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cu/cup-docker/package.nix b/pkgs/by-name/cu/cup-docker/package.nix
> @@ -0,0 +1,98 @@
> [...]
> +
> +  passthru = {
> +    inherit web;
> +    updateScript = nix-update-script {
> +      extraArgs = [
> +        "--subpackage"
> +        "web"
> +      ];

I'm used to seeing the `passthru.web` + `nix-update --subpackage web` pattern, and from my knowledge of the `nix-update` code I am under the impression that this works?
