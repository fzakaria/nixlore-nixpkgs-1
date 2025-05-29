From: "commiterate" <commiterate@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] sonar-scanner-cli-minimal: init at 7.1.0.4889
Date: Thu, 29 May 2025 16:24:40 +0000
Message-ID: <409394.rc2114310690@nixpkgs.nixlore.dev>
In-Reply-To: <409394.patch.cbb1618779b9@nixpkgs.nixlore.dev>
References: <409394@nixpkgs.nixlore.dev> <409394.patch.cbb1618779b9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/409394#discussion_r2114310690
X-GitHub-Login: commiterate
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -1164,6 +1164,29 @@ with pkgs;
>      jdk = jdk8;
>    };
>  
> +  sonar-scanner-cli-minimal =
> +    (sonar-scanner-cli.override {
> +      jre = jre_minimal.override {
> +        jdk = jdk21_headless;

We can use `jdk_headless` since it tracks the latest LTS release (which is currently `jdk21_headless`).

https://github.com/NixOS/nixpkgs/blob/f062b72dc86d2b7078626df2d0014913f6e00b44/pkgs/top-level/all-packages.nix#L5749

That way we don't have to bump this every time there's a new LTS release.
