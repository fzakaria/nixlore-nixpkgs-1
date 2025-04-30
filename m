From: "phanirithvij" <phanirithvij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] flashlabel-yxwl: init at 1.2.1
Date: Wed, 30 Apr 2025 15:48:55 +0000
Message-ID: <350375.rc2068968437@nixpkgs.nixlore.dev>
In-Reply-To: <350375.patch.899c84efdbe5@nixpkgs.nixlore.dev>
References: <350375@nixpkgs.nixlore.dev> <350375.patch.899c84efdbe5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/350375#discussion_r2068968437
X-GitHub-Login: phanirithvij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fl/flashlabel-yxwl/package.nix b/pkgs/by-name/fl/flashlabel-yxwl/package.nix
> @@ -0,0 +1,83 @@
> [...]
> +  pname = "flashlabel-yxwl";
> +  version = "1.2.1";
> +
> +  # The source URL currently redirects through “pCloud”, a file storage service
> +  # that resists direct downloads.
> +  src = requireFile {
> +    name = "A4_Linux_Driver_Ver${version}.run";
> +    url = meta.downloadPage;

I'd avoid this personally and leave the full url instead as I don't see anyone else doing so in nixpkgs.
```suggestion
    url = "https://flashlabel.net/YXWL-A4driver-linux";
```
