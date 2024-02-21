From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sbd: init at 1.37
Date: Wed, 21 Feb 2024 01:36:09 +0000
Message-ID: <290280.rc1496757203@nixpkgs.nixlore.dev>
In-Reply-To: <290280.patch.8cdaf9cd1492@nixpkgs.nixlore.dev>
References: <290280@nixpkgs.nixlore.dev> <290280.patch.8cdaf9cd1492@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/290280#discussion_r1496757203
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sb/sbd/package.nix b/pkgs/by-name/sb/sbd/package.nix
> @@ -0,0 +1,36 @@
> [...]
> +}:
> +
> +stdenv.mkDerivation (finalAttrs: {
> +  pname = "sbd";
> +  version = "1.36";
> +
> +  src = fetchurl {
> +    url = "https://dl.packetstormsecurity.net/UNIX/netcat/sbd-${finalAttrs.version}.tar.gz";

```suggestion
    url = "https://web.archive.org/web/20220626230420/http://www.tigerteam.se/dl/sbd/sbd-${finalAttrs.version}.tar.gz"
```
the packetsotrmsecurity url failed for me.
```console
 curl  -O https://dl.packetstormsecurity.net/UNIX/netcat/sbd-1.36.tar.gz
curl: (7) Failed to connect to dl.packetstormsecurity.net port 443 after 18 ms: Connection refused
```

oh it is on the pihole block list...
