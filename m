From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] warp-terminal: added passthru update script
Date: Sun, 03 Mar 2024 06:20:15 +0000
Message-ID: <292928.rc1510182032@nixpkgs.nixlore.dev>
In-Reply-To: <292928.patch.aa9b78da891f@nixpkgs.nixlore.dev>
References: <292928@nixpkgs.nixlore.dev> <292928.patch.aa9b78da891f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/292928#discussion_r1510182032
X-GitHub-Login: ghost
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

the comment is no longer valid as there are now separate versions  in the json file.

would be nice if the file isn't downloaded on every check.
```console
curl -s -o /dev/null -w %{redirect_url} https://app.warp.dev/download\?package\=pacman
```
works but also has drawbacks if there are multiple redirects.
