From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gerbolyze: init at v3.1.7, gerbonara: init at v1.2.0
Date: Thu, 15 Feb 2024 00:16:27 +0000
Message-ID: <286368.rc1490218117@nixpkgs.nixlore.dev>
In-Reply-To: <286368.patch.a9ae08ce3d8c@nixpkgs.nixlore.dev>
References: <286368@nixpkgs.nixlore.dev> <286368.patch.a9ae08ce3d8c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/286368#discussion_r1490218117
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ge/gerbolyze/package.nix b/pkgs/by-name/ge/gerbolyze/package.nix
> @@ -0,0 +1,95 @@
> [...]
> +      homepage = "https://github.com/jaseg/gerbolyze";
> +      license = with licenses; [ agpl3 ];
> +      maintainers = with maintainers; [ wulfsta ];
> +      mainProgram = "svg-flatten";
> +    };
> +  };
> +in python3Packages.buildPythonApplication rec {
> +  inherit version src svg-flatten;

the environ variable `$svg-flatten` isn't used.

```suggestion
  inherit version src;
```
