From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] mobsf: init at 4.3.0
Date: Mon, 10 Mar 2025 12:16:56 +0000
Message-ID: <363017.rc1987170556@nixpkgs.nixlore.dev>
In-Reply-To: <363017.patch.c0a49bd79048@nixpkgs.nixlore.dev>
References: <363017@nixpkgs.nixlore.dev> <363017.patch.c0a49bd79048@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/363017#discussion_r1987170556
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mo/mobsf/package.nix b/pkgs/by-name/mo/mobsf/package.nix
> @@ -0,0 +1,144 @@
> [...]
> +  ];
> +
> +  # Remove the beautifulsoup4 dummy package requirement
> +  pythonRemoveDeps = [ "bs4" ];
> +
> +  makeWrapperArgs = [
> +    "--set MOBSF_JADX_BINARY ${jadx}/bin/jadx"
> +    "--set MOBSF_BUNDLE_TOOL ${bundletool}/bin/bundletool"

```suggestion
    "--set MOBSF_BUNDLE_TOOL ${lib.getExe bundletool}"
```
