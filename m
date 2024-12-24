From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] waymore: init at 4.7
Date: Tue, 24 Dec 2024 12:16:02 +0000
Message-ID: <366822.rc1896702061@nixpkgs.nixlore.dev>
In-Reply-To: <366822.patch.ab9f4b1ab35f@nixpkgs.nixlore.dev>
References: <366822@nixpkgs.nixlore.dev> <366822.patch.ab9f4b1ab35f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/366822#discussion_r1896702061
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/wa/waymore/package.nix b/pkgs/by-name/wa/waymore/package.nix
> @@ -0,0 +1,52 @@
> [...]
> +  ];
> +
> +  versionCheckProgramArg = [ "--version" ];
> +
> +  meta = {
> +    description = "Find way more from the Wayback Machine";
> +    homepage = "https://github.com/xnl-h4ck3r/waymore";
> +    changelog = "https://github.com/xnl-h4ck3r/waymore/releases/tag/${src.tag}";

```suggestion
    changelog = "https://github.com/xnl-h4ck3r/waymore/releases/tag/v${version}";
```
Unfortunately, it was discovered that using `src.*` in `meta.changelog` could break evaluation if users would override the package.
