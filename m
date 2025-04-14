From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rure: use only nix2 commands in the update script
Date: Mon, 14 Apr 2025 20:11:54 +0000
Message-ID: <398598.rc2042861535@nixpkgs.nixlore.dev>
In-Reply-To: <398598.patch.4a80f5747025@nixpkgs.nixlore.dev>
References: <398598@nixpkgs.nixlore.dev> <398598.patch.4a80f5747025@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/398598#discussion_r2042861535
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ru/rure/update.sh b/pkgs/by-name/ru/rure/update.sh
> @@ -27,7 +27,7 @@ cat > pin.json <<EOF
>  {
>    "pname": "$crate",
>    "version": "$version",
> -  "hash": "$(nix hash to-sri --type sha256 "$(printf '%s' "$prefetch" | head -n1)")"
> +  "hash": "$(nix-hash --type sha256 --to-sri "$(printf '%s' "$prefetch" | head -n1)")"

The solution is probably to avoid the sri conversion altogether (untested).

```suggestion
  "hash": "sha256:$(printf '%s' "$prefetch" | head -n1)"
```
