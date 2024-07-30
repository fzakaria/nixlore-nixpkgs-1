From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] auto-editor: init at 25.3.0
Date: Tue, 30 Jul 2024 14:42:10 +0000
Message-ID: <317557.rc1697094454@nixpkgs.nixlore.dev>
In-Reply-To: <317557.patch.4f2b5f378856@nixpkgs.nixlore.dev>
References: <317557@nixpkgs.nixlore.dev> <317557.patch.4f2b5f378856@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/317557#discussion_r1697094454
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/au/auto-editor/package.nix b/pkgs/by-name/au/auto-editor/package.nix
> @@ -0,0 +1,68 @@
> [...]
> +    numpy
> +    av
> +  ];
> +
> +  pythonImportsCheck = [ "auto_editor" ];
> +
> +  postInstallCheck = ''
> +    $out/bin/auto-editor test all

```suggestion
  checkPhase = ''
    runHook preCheck
  
    $out/bin/auto-editor test all
  
    runHook postCheck
```
