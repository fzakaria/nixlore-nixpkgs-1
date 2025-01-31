From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] diversion-cli: init at 0.7.195
Date: Fri, 31 Jan 2025 07:30:16 +0000
Message-ID: <378210.rc1936790808@nixpkgs.nixlore.dev>
In-Reply-To: <378210.patch.a469de9c000d@nixpkgs.nixlore.dev>
References: <378210@nixpkgs.nixlore.dev> <378210.patch.a469de9c000d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/378210#discussion_r1936790808
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/di/diversion-cli/update.sh b/pkgs/by-name/di/diversion-cli/update.sh
> @@ -0,0 +1,17 @@
> [...]
> +ARCH=$(uname -m| tr '[:upper:]' '[:lower:]')
> +
> +curl -#L "https://dv-binaries.s3.us-east-2.amazonaws.com/linux_x86_64/dv" --output "./dv"
> +chmod a+x ./dv
> +
> +new_version="$(./dv --version | grep -oP '(\d+\.)?(\d+\.)?(\*|\d+).*')"
> +
> +update-source-version diversion-cli "$new_version"

Fairly sure this would always fail, since the source hash does not depend on the version.
Probably it would be easiest to also replace the source URL, and have a comment in the derivation to archive the URL before committing the update.
