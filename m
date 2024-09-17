From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] inputmodule: init inputmodule-control (pkg), init inputmodule (module)
Date: Tue, 17 Sep 2024 04:30:57 +0000
Message-ID: <307293.rc1762270892@nixpkgs.nixlore.dev>
In-Reply-To: <307293.patch.bcab2a1246c5@nixpkgs.nixlore.dev>
References: <307293@nixpkgs.nixlore.dev> <307293.patch.bcab2a1246c5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/307293#discussion_r1762270892
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/in/inputmodule-control/package.nix b/pkgs/by-name/in/inputmodule-control/package.nix
> @@ -0,0 +1,56 @@
> [...]
> +  postInstall = ''
> +    install -Dm644 release/50-framework-inputmodule.rules $out/etc/udev/rules.d/50-framework-inputmodule.rules
> +  '';
> +
> +  passthru.tests.version = testers.testVersion {
> +    package = inputmodule-control;
> +    command = "${meta.mainProgram} --version";
> +    version = "${meta.mainProgram} ${version}";

```suggestion
```

Should work now?
