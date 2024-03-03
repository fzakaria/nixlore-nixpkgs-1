From: "imadnyc" <imadnyc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] warp-terminal: added passthru update script
Date: Sun, 03 Mar 2024 07:52:34 +0000
Message-ID: <292928.rc1510206951@nixpkgs.nixlore.dev>
In-Reply-To: <292928.rc1510182032@nixpkgs.nixlore.dev>
References: <292928@nixpkgs.nixlore.dev> <292928.rc1510182032@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/292928#discussion_r1510206951
X-GitHub-Login: imadnyc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/wa/warp-terminal/update.sh b/pkgs/by-name/wa/warp-terminal/update.sh
> @@ -0,0 +1,37 @@
> [...]
> +}
> +
> +json_set() {
> +    jq --arg x "$2" "$1 = \$x" < "$dirname/versions.json" | sponge "$dirname/versions.json"
> +}
> +
> +# it's fine to use just the linux URL because the package also assumes the versioning is the same between darwin and linux
> +version=$(curl -Ls -o /dev/null -w %{url_effective} https://app.warp.dev/download\?package\=pacman 2>&1 | grep -oP -m 1 "(?<=v)[\d.\w]+" | head -1)

I decided to keep it in because it's writing the same version to both, though if it's confusing I could remove it. And I tried not pulling the entire file, but otherwise it wouldn't get the final destination url. the `-I` flag is what that's supposed to do but it doesn't follow through all the redirects.
