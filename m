From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] age: skip flaky plugin test
Date: Mon, 06 Nov 2023 00:23:24 +0000
Message-ID: <265753.rc1382683499@nixpkgs.nixlore.dev>
In-Reply-To: <265753.patch.2e5986a5e5c8@nixpkgs.nixlore.dev>
References: <265753@nixpkgs.nixlore.dev> <265753.patch.2e5986a5e5c8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/265753#discussion_r1382683499
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/age/default.nix b/pkgs/tools/security/age/default.nix
> @@ -53,6 +53,11 @@ buildGoModule rec {
>      fi
>    '';
>  
> +  # plugin test is flaky on darwin, see https://github.com/FiloSottile/age/issues/517
> +  preCheck = lib.optionalString stdenv.isDarwin ''
> +    buildFlagsArray+=("-skip" "TestScript/plugin")
> +  '';

```suggestion
  checkFlags = lib.optionals stdenv.isDarwin [
    "-skip" "TestScript/plugin"
  ];
```

i think using [checkFlags](https://github.com/NixOS/nixpkgs/blob/ae52f963b8f098befb9914cc9220c29c93eb845f/pkgs/build-support/go/module.nix#L208) here works.
