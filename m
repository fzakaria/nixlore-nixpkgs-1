From: "aescalera-defenseunicorns" <aescalera-defenseunicorns@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] uds: init at 0.27.6
Date: Fri, 06 Jun 2025 16:43:05 +0000
Message-ID: <414375.rc2132522001@nixpkgs.nixlore.dev>
In-Reply-To: <414375.rc2132423518@nixpkgs.nixlore.dev>
References: <414375@nixpkgs.nixlore.dev> <414375.rc2132423518@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/414375#discussion_r2132522001
X-GitHub-Login: aescalera-defenseunicorns
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ud/uds/package.nix b/pkgs/by-name/ud/uds/package.nix
> @@ -0,0 +1,88 @@
> [...]
> +
> +  env = {
> +    CGO_ENABLED = if stdenv.hostPlatform.isDarwin then "1" else "0";
> +  };
> +
> +  ldflags =
> +    let
> +      # Get versions from go.sum file

> Maybe, why do you need to do this?

uds embeds other CLI tools like zarf and k9s, both of which need to be aware of things like the `k8s.io/client-go` package version for k8s compatibility.

An alternative approach would be for me to make a template that we maintain on the uds repo which renders this `package.nix` with hard-coded versions. That might simplify my PR automation as well.
