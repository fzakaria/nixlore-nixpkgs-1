From: "prusnak" <prusnak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lightning-terminal: init at 0.14.1-alpha
Date: Fri, 28 Feb 2025 20:07:00 +0000
Message-ID: <383162.rc1975955581@nixpkgs.nixlore.dev>
In-Reply-To: <383162.patch.b38b9c493f3c@nixpkgs.nixlore.dev>
References: <383162@nixpkgs.nixlore.dev> <383162.patch.b38b9c493f3c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/383162#discussion_r1975955581
X-GitHub-Login: prusnak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/lightning-terminal/package.nix b/pkgs/by-name/li/lightning-terminal/package.nix
> @@ -0,0 +1,106 @@
> [...]
> +    versionCheckHook
> +  ];
> +
> +  lightning-app = mkYarnPackage {
> +    pname = "lightning-app";
> +    src = "${src}/app";
> +    version = "0.0.1";
> +    packageJSON = ./package.json;

maybe this would work too so we don't need to add a local copy of `package.json` to nixpkgs?
```suggestion
    packageJSON = "${src}/app/package.json";
```
