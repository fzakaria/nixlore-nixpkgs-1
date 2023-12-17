From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] authentik: init at 2023.10.7
Date: Sun, 17 Dec 2023 12:11:30 +0000
Message-ID: <271885.rc1429141421@nixpkgs.nixlore.dev>
In-Reply-To: <271885.patch.3d9a9b12aba3@nixpkgs.nixlore.dev>
References: <271885@nixpkgs.nixlore.dev> <271885.patch.3d9a9b12aba3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/271885#discussion_r1429141421
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/au/authentik/package.nix b/pkgs/by-name/au/authentik/package.nix
> @@ -0,0 +1,248 @@
> [...]
> +    src = runCommand "authentik-proxy-source" {} ''
> +      mkdir -p $out/web $out/authentik
> +
> +      cp -r ${src}/cmd ${src}/internal $out/
> +      cp -r ${src}/authentik/lib $out/authentik/
> +      cp ${src}/web/static.go $out/web/
> +
> +      cp ${src}/web/robots.txt ${src}/web/security.txt $out/web/

```suggestion
      cp ${src}/web/* $out/web/
```

Any reason to not copy everything?
