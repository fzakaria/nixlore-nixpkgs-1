From: "zi3m5f" <zi3m5f@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] breitbandmessung: 3.3.0 -> 3.6.0
Date: Thu, 14 Mar 2024 21:43:29 +0000
Message-ID: <295875.rc1525519874@nixpkgs.nixlore.dev>
In-Reply-To: <295875.patch.fe98800c73a3@nixpkgs.nixlore.dev>
References: <295875@nixpkgs.nixlore.dev> <295875.patch.fe98800c73a3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/295875#discussion_r1525519874
X-GitHub-Login: zi3m5f
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/breitbandmessung/update.sh b/pkgs/applications/networking/breitbandmessung/update.sh
> @@ -0,0 +1,29 @@
> [...]
> +
> +if [[ $current != $latest ]]; then
> +  linux_hash="$(nix store prefetch-file --json https://download.breitbandmessung.de/bbm/Breitbandmessung-${latest}-linux.deb | jq -r .hash)"
> +  darwin_hash="$(nix store prefetch-file --json https://download.breitbandmessung.de/bbm/Breitbandmessung-${latest}-mac.dmg | jq -r .hash)"
> +
> +  cat <<EOF >"$PACKAGE_DIR/sources.nix"
> +{
> +  version = "3.6.0";

```suggestion
  version = "${latest}";
```
Seems it should be `latest`?
