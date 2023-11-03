From: "Lurkki14" <Lurkki14@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cosmic-edit: init at unstable-2023-11-02
Date: Fri, 03 Nov 2023 08:49:23 +0000
Message-ID: <265103.rc1381311726@nixpkgs.nixlore.dev>
In-Reply-To: <265103.patch.61c170a59ff4@nixpkgs.nixlore.dev>
References: <265103@nixpkgs.nixlore.dev> <265103.patch.61c170a59ff4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/265103#discussion_r1381311726
X-GitHub-Login: Lurkki14
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/cosmic-edit/default.nix b/pkgs/applications/editors/cosmic-edit/default.nix
> @@ -0,0 +1,80 @@
> [...]
> +    (placeholder "out")
> +    "--set"
> +    "bin-src"
> +    "target/${rust.lib.toRustTargetSpecShort stdenv.hostPlatform}/release/cosmic-edit"
> +  ];
> +
> + postInstall = ''
> +    wrapProgram "$out/bin/${pname}" \

```suggestion
    wrapProgram "$out/bin/cosmic-edit" \
```
Using `pname` here is a little misleading, since it can seem its value would change here when overriding `pname`
