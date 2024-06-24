From: "Ramblurr" <Ramblurr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cq: init at 2024.06.24-12.10
Date: Mon, 24 Jun 2024 09:20:14 +0000
Message-ID: <321821.rc1650662718@nixpkgs.nixlore.dev>
In-Reply-To: <321821.patch.a677b148fb7e@nixpkgs.nixlore.dev>
References: <321821@nixpkgs.nixlore.dev> <321821.patch.a677b148fb7e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/321821#discussion_r1650662718
X-GitHub-Login: Ramblurr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cq/cq/package.nix b/pkgs/by-name/cq/cq/package.nix
> @@ -0,0 +1,45 @@
> [...]
> +    "--initialize-at-build-time"
> +    "--no-server"
> +    "-H:ReflectionConfigurationFiles=${build-src}/package/reflection-config.json"
> +  ];
> +
> +  meta = with lib; {
> +    description = "Clojure Query: A Command-line Data Processor for JSON, YAML, EDN, XML and more";
> +    homepage = "https://github.com/markus-wa/cq";

For better package metadata you could add,

```
    changelog = "https://github.com/markus-wa/cq/releases/releases/tag/${version}";
```

and this will also trigger the update bot to automatically submit PRs for new versions.
