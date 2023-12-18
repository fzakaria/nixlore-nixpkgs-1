From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] authentik: init at 2023.10.7
Date: Mon, 18 Dec 2023 12:01:03 +0000
Message-ID: <271885.rc1430046876@nixpkgs.nixlore.dev>
In-Reply-To: <271885.rc1429289532@nixpkgs.nixlore.dev>
References: <271885@nixpkgs.nixlore.dev> <271885.rc1429289532@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/271885#discussion_r1430046876
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/au/authentik/package.nix b/pkgs/by-name/au/authentik/package.nix
> @@ -0,0 +1,248 @@
> [...]
> +    installPhase = ''
> +      mkdir $out
> +      cp -r dist $out/dist
> +      cp -r authentik $out/authentik
> +    '';
> +
> +    NODE_ENV = "production";
> +    NODE_OPTIONS = "--openssl-legacy-provider";

generally i prefer 
```suggestion
    env.NODE_ENV = "production";
    env.NODE_OPTIONS = "--openssl-legacy-provider";
```

which can easily be applied treewide
