From: "Pandapip1" <Pandapip1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] Depthaiv3 alpha15
Date: Thu, 10 Jul 2025 14:04:33 +0000
Message-ID: <402019.rc2197841078@nixpkgs.nixlore.dev>
In-Reply-To: <402019.patch.b86b6dbe1e73@nixpkgs.nixlore.dev>
References: <402019@nixpkgs.nixlore.dev> <402019.patch.b86b6dbe1e73@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/402019#discussion_r2197841078
X-GitHub-Login: Pandapip1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/de/depthai-core/generic.nix b/pkgs/by-name/de/depthai-core/generic.nix
> @@ -0,0 +1,315 @@
> [...]
> +    };
> +
> +    patches = [ ./001-Ws-protocol-add-missing-libs.patch ];
> +  });
> +
> +  prefixVar = "\${" + "prefix}";
> +  # Latest commits are not compatible, use older version
> +  xtensorCompat = xtensor.overrideAttrs (old: {

`old` is seemingly not used

```suggestion
  xtensorCompat = xtensor.overrideAttrs {
```
