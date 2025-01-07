From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rquickshare: build from source
Date: Tue, 07 Jan 2025 11:27:13 +0000
Message-ID: <368138.rc1905318472@nixpkgs.nixlore.dev>
In-Reply-To: <368138.patch.3e01957c7e9a@nixpkgs.nixlore.dev>
References: <368138@nixpkgs.nixlore.dev> <368138.patch.3e01957c7e9a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/368138#discussion_r1905318472
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/rq/rquickshare/package.nix b/pkgs/by-name/rq/rquickshare/package.nix
> @@ -1,34 +1,116 @@
> [...]
> +      libsoup_3
> +    ]
> +    ++ lib.optionals (app-type == "legacy") [
> +      webkitgtk_4_0
> +      libsoup_2_4
> +    ];
> +
> +  passthru.updateScript = writeShellScript "update-rquickshare.sh" ''

```suggestion
  passthru.updateScript = lib.mkIf (app-type == "main") writeShellScript "update-rquickshare.sh" ''
```
