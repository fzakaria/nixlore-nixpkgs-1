From: "msanft" <msanft@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] insync-nautilus: init at 3.8.7.50516
Date: Tue, 09 Apr 2024 09:12:29 +0000
Message-ID: <302422.rc1557281444@nixpkgs.nixlore.dev>
In-Reply-To: <302422.patch.02d5d463dcb3@nixpkgs.nixlore.dev>
References: <302422@nixpkgs.nixlore.dev> <302422.patch.02d5d463dcb3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/302422#discussion_r1557281444
X-GitHub-Login: msanft
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/in/insync-nautilus/package.nix b/pkgs/by-name/in/insync-nautilus/package.nix
> @@ -0,0 +1,53 @@
> [...]
> +  pname = "insync-nautilus";
> +  version = lib.getVersion insync;
> +  pyproject = true;
> +
> +  # Download latest from: https://www.insynchq.com/downloads/linux#nautilus
> +
> +  src = fetchurl {
> +    url = "https://web.archive.org/web/20240409080611/https://cdn.insynchq.com/builds/linux/insync-nautilus_${finalAttrs.version}_all.deb";

```suggestion
    urls = [
      "https://cdn.insynchq.com/builds/linux/insync-nautilus_${finalAttrs.version}_all.deb"
      "https://web.archive.org/web/20240409080611/https://cdn.insynchq.com/builds/linux/insync-nautilus_${finalAttrs.version}_all.deb"
    ];
```
