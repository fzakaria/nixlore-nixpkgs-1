From: "heywoodlh" <heywoodlh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] capa: init 9.2.1
Date: Wed, 02 Jul 2025 16:56:56 +0000
Message-ID: <411848.rc2180556684@nixpkgs.nixlore.dev>
In-Reply-To: <411848@nixpkgs.nixlore.dev>
References: <411848@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/411848#discussion_r2180556684
X-GitHub-Login: heywoodlh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ca/capa/update-hashes.sh b/pkgs/by-name/ca/capa/update-hashes.sh
> @@ -0,0 +1,25 @@
> [...]
> +
> +macosArchive="${baseUrl}/releases/download/v${capa_version}/capa-v${capa_version}-macos.zip"
> +linuxArchive="${baseUrl}/releases/download/v${capa_version}/capa-v${capa_version}-linux.zip"
> +
> +darwinHash="$(nix hash convert --hash-algo sha256 --from nix32 $(nix-prefetch-url --type sha256 ${macosArchive}))"
> +linuxHash="$(nix hash convert --hash-algo sha256 --from nix32 $(nix-prefetch-url --type sha256 ${linuxArchive}))"
> +
> +sed -i "s|linuxHash = \".*\";|linuxHash = \"${linuxHash}\";|" package.nix

Implemented in latest rev. Could probably use feedback on the latest evolution of the updateScript if you have any suggestions.
