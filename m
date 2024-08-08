From: "tembleking" <tembleking@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sysdig-cli-scanner: init at 1.13.2
Date: Thu, 08 Aug 2024 14:36:12 +0000
Message-ID: <332501.rc1709653819@nixpkgs.nixlore.dev>
In-Reply-To: <332501.rc1709409432@nixpkgs.nixlore.dev>
References: <332501@nixpkgs.nixlore.dev> <332501.rc1709409432@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/332501#discussion_r1709653819
X-GitHub-Login: tembleking
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sy/sysdig-cli-scanner/update.sh b/pkgs/by-name/sy/sysdig-cli-scanner/update.sh
> @@ -0,0 +1,54 @@
> [...]
> +  echo "{" > "$VERSIONS_FILE"
> +  echo "  version = \"${LATEST_VERSION}\";" >> "$VERSIONS_FILE"
> +  for os in "${SUPPORTED_OPERATING_SYSTEMS[@]}"; do
> +    for arch in "${SUPPORTED_ARCHITECTURES[@]}"; do
> +      formatted_arch=$(formatArchitectureForURL "$arch")
> +      download_url="https://download.sysdig.com/scanning/bin/sysdig-cli-scanner/${LATEST_VERSION}/${os}/${formatted_arch}/sysdig-cli-scanner"
> +      file_hash=$(fetchFileHash "$download_url")
> +      appendToVersionsFile "$arch" "$os" "$download_url" "$file_hash"

Sounds very good, seems a good change to have.
