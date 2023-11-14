From: "ambroisie" <ambroisie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] docuseal: init at 2.1.7
Date: Tue, 14 Nov 2023 22:20:20 +0000
Message-ID: <266880.rc1393378761@nixpkgs.nixlore.dev>
In-Reply-To: <266880.r1730902461@nixpkgs.nixlore.dev>
References: <266880@nixpkgs.nixlore.dev> <266880.r1730902461@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/266880#discussion_r1393378761
X-GitHub-Login: ambroisie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/do/docuseal/web.nix b/pkgs/by-name/do/docuseal/web.nix
> @@ -0,0 +1,58 @@
> [...]
> +, rubyEnv
> +}:
> +stdenv.mkDerivation {
> +  pname = "docuseal-web";
> +  inherit version src meta;
> +
> +  offlineCache = fetchYarnDeps {
> +    yarnLock = src + "/yarn.lock";

```suggestion
    yarnLock = "${src}/yarn.lock";
```
