From: "getchoo" <getchoo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] powertabeditor: init at 2.0.21
Date: Mon, 09 Dec 2024 21:20:01 +0000
Message-ID: <363611.rc1876773355@nixpkgs.nixlore.dev>
In-Reply-To: <363611.patch.030b96073cc9@nixpkgs.nixlore.dev>
References: <363611@nixpkgs.nixlore.dev> <363611.patch.030b96073cc9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/363611#discussion_r1876773355
X-GitHub-Login: getchoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/po/powertabeditor/package.nix b/pkgs/by-name/po/powertabeditor/package.nix
> @@ -0,0 +1,60 @@
> [...]
> +  ];
> +
> +  passthru.updateScript = nix-update-script { };
> +
> +  meta = {
> +    description = "View and edit guitar tablature";
> +    homepage = "https://powertab.github.io/";
> +    changelog = "https://github.com/powertab/powertabeditor/blob/${finalAttrs.src.rev}/CHANGELOG.md";

```suggestion
    changelog = "https://github.com/powertab/powertabeditor/blob/${finalAttrs.src.tag}/CHANGELOG.md";
```
Since you're using the new `tag` argument, `rev` is null -- you could also use `finalAttrs.version` instead
