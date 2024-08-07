From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] replaceVars: init
Date: Wed, 07 Aug 2024 00:44:55 +0000
Message-ID: <301350.rc1706249293@nixpkgs.nixlore.dev>
In-Reply-To: <301350.patch.b0b3172fb409@nixpkgs.nixlore.dev>
References: <301350@nixpkgs.nixlore.dev> <301350.patch.b0b3172fb409@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/301350#discussion_r1706249293
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/replace-vars/default.nix b/pkgs/build-support/replace-vars/default.nix
> @@ -0,0 +1,77 @@
> [...]
> +  doCheck = true;
> +  dontUnpack = true;
> +  preferLocalBuild = true;
> +  allowSubstitutes = false;
> +
> +  buildPhase = ''
> +    substitute "$src" "$out" ${lib.concatStringsSep " " substitutions}
> +  '';

```suggestion
  buildPhase = ''
    runHook preBuild
    substitute "$src" "$out" ${lib.concatStringsSep " " substitutions}
    runHook postBuild
  '';
```

Pretty standard to support overriding with these hooks and not have them be ignored.
