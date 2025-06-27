From: "applePrincess" <applePrincess@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] py-wacz: init at 0.5.0
Date: Fri, 27 Jun 2025 08:00:23 +0000
Message-ID: <420437.rc2171123212@nixpkgs.nixlore.dev>
In-Reply-To: <420437.patch.b96dd66941fa@nixpkgs.nixlore.dev>
References: <420437@nixpkgs.nixlore.dev> <420437.patch.b96dd66941fa@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/420437#discussion_r2171123212
X-GitHub-Login: applePrincess
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/cdxj-indexer/default.nix b/pkgs/development/python-modules/cdxj-indexer/default.nix
> @@ -0,0 +1,61 @@
> [...]
> +    "cdxj_indexer"
> +  ];
> +
> +  # Upstream specifies idna<3.0, but the issue that triggered the pinning
> +  # has since been fixed: <https://github.com/webrecorder/cdxj-indexer/issues/26>
> +  #
> +  # Furthermore, we do not enable the signing feature at the moment.
> +  dontCheckRuntimeDeps = true;

If idna is the (only?) problem then we can use `pythonRelaxDeps` to loosen requiremnts hence builds. or any other reasons?

```suggestion
  pythonRelaxDeps = [
    "idna"
  ];
```
