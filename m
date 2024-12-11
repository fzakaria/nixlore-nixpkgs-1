From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] nextcloud: add recognize app
Date: Wed, 11 Dec 2024 16:35:41 +0000
Message-ID: <333545.rc1880529610@nixpkgs.nixlore.dev>
In-Reply-To: <333545.patch.7c9903f45348@nixpkgs.nixlore.dev>
References: <333545@nixpkgs.nixlore.dev> <333545.patch.7c9903f45348@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/333545#discussion_r1880529610
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/nextcloud/packages/apps/recognize.nix b/pkgs/servers/nextcloud/packages/apps/recognize.nix
> @@ -0,0 +1,136 @@
> [...]
> +      tar -xzpf "${builtins.elemAt srcs 1}" -C recognize --strip-components=1 recognize-${version}/models
> +    ''
> +    + lib.optionalString useLibTensorflow ''
> +      # Place the tensorflow lib at the right place for building
> +      tar -xzpf "${builtins.elemAt srcs 2}" -C recognize/node_modules/@tensorflow/tfjs-node/deps
> +    '';
> +
> +  patchPhase = ''

```suggestion
  postPatch = ''
```
