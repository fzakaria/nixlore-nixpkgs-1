From: "getchoo" <getchoo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/gotenberg: init
Date: Thu, 11 Jul 2024 21:24:30 +0000
Message-ID: <326372.rc1674710735@nixpkgs.nixlore.dev>
In-Reply-To: <326372.patch.7b9a81acb066@nixpkgs.nixlore.dev>
References: <326372@nixpkgs.nixlore.dev> <326372.patch.7b9a81acb066@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/326372#discussion_r1674710735
X-GitHub-Login: getchoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/go/gotenberg/package.nix b/pkgs/by-name/go/gotenberg/package.nix
> @@ -0,0 +1,100 @@
> [...]
> +
> +  vendorHash = "sha256-w9Q3hK8d5NwDYp8kydrWrlBlOmMyDqDixdv3z79yhK8=";
> +
> +  patchPhase = ''
> +    find ./pkg -name '*_test.go' -exec sed -i -e 's#/tests#${src}#g' {} \;
> +  '';
> +
> +  nativeBuildInputs = [ makeWrapper ];

```suggestion
  nativeBuildInputs = [ makeBinaryWrapper ];
```

we don't use variable expansion or anything here, so i think we should be fine with a (faster) binary wrapper
