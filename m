From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] robotframework-browser: init at 19.6.2
Date: Thu, 31 Jul 2025 20:07:34 +0000
Message-ID: <425503.rc2246280315@nixpkgs.nixlore.dev>
In-Reply-To: <425503.patch.3dbd22798422@nixpkgs.nixlore.dev>
References: <425503@nixpkgs.nixlore.dev> <425503.patch.3dbd22798422@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/425503#discussion_r2246280315
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/robotframework-browser/default.nix b/pkgs/development/python-modules/robotframework-browser/default.nix
> @@ -0,0 +1,123 @@
> [...]
> +    wrapt
> +  ];
> +
> +  # We fake a run of rfbrowser init
> +  # + grpc_tools_node_protoc already includes the plugin and is not runnable via npm
> +  # since nix directly builds it from C++ sources to avoid to use pre-build binaries
> +  # downloaded by npm
> +  patchPhase = ''

```suggestion
  postPatch = ''
```
we do not want to break patches
