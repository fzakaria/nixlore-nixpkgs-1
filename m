From: "imadnyc" <imadnyc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] warp-terminal: added passthru update script
Date: Sun, 03 Mar 2024 05:30:47 +0000
Message-ID: <292928.rc1510170699@nixpkgs.nixlore.dev>
In-Reply-To: <292928.rc1510165819@nixpkgs.nixlore.dev>
References: <292928@nixpkgs.nixlore.dev> <292928.rc1510165819@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/292928#discussion_r1510170699
X-GitHub-Login: imadnyc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/wa/warp-terminal/update.sh b/pkgs/by-name/wa/warp-terminal/update.sh
> @@ -0,0 +1,30 @@
> [...]
> +fi
> +
> +# manually updating hash because update-source-version's --system flag expects an explicit platform + architecture, not just a generic platform
> +macOS_url="https://releases.warp.dev/stable/v$version/Warp.dmg";
> +macOS_hash=$(nix-prefetch-url --type sha256 $macOS_url)
> +
> +# this monstrosity is needed to find the second appearance of [ hash = "..."; ] and replace it with the correct hash
> +sed -i '/hash = ".*";/{G;s/\nX\{1\}//;tend;x;s/^/X/;x;P;d};p;d;:end;s/hash = ".*"/hash = "'"$macOS_hash"'"/;:a;n;ba' "$dirname/package.nix"

Thanks for the writeup! I really appreciate the explanation instead of just changing it. I have the fixed up version that should be ready.
