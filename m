From: "sikmir" <sikmir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] opcua-commander: init at 0.37.0
Date: Sat, 23 Mar 2024 11:37:28 +0000
Message-ID: <298088.rc1536618804@nixpkgs.nixlore.dev>
In-Reply-To: <298088.patch.4eea91bac0d4@nixpkgs.nixlore.dev>
References: <298088@nixpkgs.nixlore.dev> <298088.patch.4eea91bac0d4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/298088#discussion_r1536618804
X-GitHub-Login: sikmir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/op/opcua-commander/package.nix b/pkgs/by-name/op/opcua-commander/package.nix
> @@ -0,0 +1,40 @@
> [...]
> +  };
> +
> +  npmDepsHash = "sha256-Ux1X/3sam9WHrTfqoWv1r9p3pJOs6BaeFsxHizAvjXA=";
> +  nativeBuildInputs = [ esbuild typescript makeWrapper ];
> +
> +  postPatch = ''
> +    substituteInPlace package.json \
> +      --replace-warn "npx -y esbuild" "npx -y ${esbuild}/bin/esbuild"

Even better:
```suggestion
      --replace-warn "npx -y esbuild" "esbuild"
```
