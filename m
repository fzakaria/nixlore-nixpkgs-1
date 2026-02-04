From: "siraben" <siraben@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nix-prefetch-scripts: add nix-prefetch-fossil
Date: Wed, 04 Feb 2026 14:40:17 +0000
Message-ID: <407091.rc2764362578@nixpkgs.nixlore.dev>
In-Reply-To: <407091.rc2762828298@nixpkgs.nixlore.dev>
References: <407091@nixpkgs.nixlore.dev> <407091.rc2762828298@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/407091#discussion_r2764362578
X-GitHub-Login: siraben
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/fetchfossil/nix-prefetch-fossil b/pkgs/build-support/fetchfossil/nix-prefetch-fossil
> @@ -0,0 +1,125 @@
> [...]
> +actualDate=$(echo "$checkoutLine" | sed 's/^checkout:[[:space:]]*//' | tr -s ' ' | cut -d' ' -f2)
> +cd - >/dev/null
> +
> +# Remove the fossil checkout file
> +rm -f "$checkoutDir/.fslckout"
> +
> +# Calculate the hash
> +hash=$(nix-hash --type "$hashType" --base32 "$checkoutDir")

Quotes are only needed if you use `$(...)` as an argument to a command
