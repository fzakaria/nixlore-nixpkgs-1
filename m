From: "sarahec" <sarahec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] ioitiki/code-cursor 45- > 47
Date: Thu, 27 Mar 2025 04:43:48 +0000
Message-ID: <393606.rc2015628414@nixpkgs.nixlore.dev>
In-Reply-To: <393606.patch.da0b5ee9a78e@nixpkgs.nixlore.dev>
References: <393606@nixpkgs.nixlore.dev> <393606.patch.da0b5ee9a78e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/393606#discussion_r2015628414
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/co/code-cursor/package.nix b/pkgs/by-name/co/code-cursor/package.nix
> @@ -103,36 +103,23 @@ stdenvNoCC.mkDerivation {
> [...]
> -      baseUrl="https://download.todesktop.com/230313mzl4w4u92"
> -      latestLinux="$(curl -s $baseUrl/latest-linux.yml)"
> -      latestDarwin="$(curl -s $baseUrl/latest-mac.yml)"
> -      linuxVersion="$(echo "$latestLinux" | yq -r .version)"
> +      # Check the latest version from Cursor's website
> +      version=$(curl -s "https://download.cursor.sh/latest-versions.json" | jq -r '.latestVers.main.ver')
> +      buildId=$(curl -s "https://download.cursor.sh/latest-versions.json" | jq -r '.latestVers.main.buildId')
> +      baseUrl="https://downloads.cursor.com/production/$buildId"

You *must* check to see if the linux and darwin versions are the same before proceeding.
