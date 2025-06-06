From: "aescalera-defenseunicorns" <aescalera-defenseunicorns@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] uds: init at 0.27.6
Date: Fri, 06 Jun 2025 15:37:52 +0000
Message-ID: <414375.rc2132423518@nixpkgs.nixlore.dev>
In-Reply-To: <414375.patch.e9c5db1622fb@nixpkgs.nixlore.dev>
References: <414375@nixpkgs.nixlore.dev> <414375.patch.e9c5db1622fb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/414375#discussion_r2132423518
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

Hi! Thanks for the comment.
This is my first time contributing to nixpkgs.
I'm excited to become a part of this community; thank you for your help and patience in getting this PR shipped.

From what I understand, I can solve this issue by moving the logic to the `configure` or `preBuild` phases.
Does that track  with what you're seeing?
