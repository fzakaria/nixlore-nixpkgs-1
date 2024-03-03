From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] warp-terminal: added passthru update script
Date: Sun, 03 Mar 2024 04:49:09 +0000
Message-ID: <292928.rc1510165819@nixpkgs.nixlore.dev>
In-Reply-To: <292928.patch.aa9b78da891f@nixpkgs.nixlore.dev>
References: <292928@nixpkgs.nixlore.dev> <292928.patch.aa9b78da891f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/292928#discussion_r1510165819
X-GitHub-Login: ghost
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

you can put the hash and version in a json file and have your update script read / write the json file, and have the derivation import the json.

see:
https://github.com/NixOS/nixpkgs/blob/268690ff59e25a06a7c782900144df92ed545584/pkgs/servers/invidious/default.nix


```json
{
	"darwin" : {
		"hash" : "sha256-tFtoD8URMFfJ3HRkyKStuDStFkoRIV97y9kV4pbDPro=",
		"version" : "0.2024.02.20.08.01.stable_01"
	},
	"linux" : {
		"hash" : "sha256-L8alnqSE4crrDozRfPaAAMkLc+5+8d9XBKd5ddsxmD0=",
		"version" : "0.2024.02.20.08.01.stable_01"
	}
}
```

then in nix
```nix
let
pname = "warp-terminal";
versions = lib.importJSON ./versions.json;

linux = stdenv.mkDerivation (finalAttrs:  {
  inherit pname meta;
  inherit (versions.linux) version;
  src = fetchurl {
    inherit (versions.linux) hash;
    url = "https://releases.warp.dev/stable/v${finalAttrs.version}/warp-terminal-v${finalAttrs.version}-1-x86_64.pkg.tar.zst";
  };
[...]
```
