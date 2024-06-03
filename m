From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mako: fix cross-compilation
Date: Mon, 03 Jun 2024 12:41:53 +0000
Message-ID: <316889.rc1624393153@nixpkgs.nixlore.dev>
In-Reply-To: <316889.patch.b5f3ca622c8a@nixpkgs.nixlore.dev>
References: <316889@nixpkgs.nixlore.dev> <316889.patch.b5f3ca622c8a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/316889#discussion_r1624393153
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ma/mako/package.nix b/pkgs/by-name/ma/mako/package.nix
> @@ -14,6 +27,7 @@ stdenv.mkDerivation (finalAttrs: {
>      sha256 = "sha256-QtYtondP7E5QXLRnmcaOQlAm9fKXctfjxeUFqK6FnnE=";
>    };

```suggestion

  strictDeps = true;
```

which is already implicitly set for cross-comp, but this will help enforce correct dependency specification when build == host platform
