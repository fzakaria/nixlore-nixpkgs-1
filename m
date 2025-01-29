From: "sarahec" <sarahec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python312Packages.firebase-admin: init at 6.6.0
Date: Wed, 29 Jan 2025 01:32:07 +0000
Message-ID: <375130.rc1933086902@nixpkgs.nixlore.dev>
In-Reply-To: <375130.patch.8cae4b0d6959@nixpkgs.nixlore.dev>
References: <375130@nixpkgs.nixlore.dev> <375130.patch.8cae4b0d6959@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/375130#discussion_r1933086902
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/firebase-admin/default.nix b/pkgs/development/python-modules/firebase-admin/default.nix
> @@ -0,0 +1,55 @@
> [...]
> +  ];
> +
> +  meta = with lib; {
> +    description = "Firebase Admin Python SDK";
> +    homepage = "https://github.com/firebase/firebase-admin-python";
> +    license = licenses.asl20;
> +    maintainers = with maintainers; [ jhahn ];
> +  };

```suggestion
  meta = {
    description = "Firebase Admin Python SDK";
    homepage = "https://github.com/firebase/firebase-admin-python";
    changelog = "https://github.com/firebase/firebase-admin-python/releases/tag/v${ version}";
    license = lib.licenses.asl20;
    maintainers = with lib.maintainers; [ jhahn ];
  };
```

`with lib` is deprecated, so `lib` should be inlined like this.
