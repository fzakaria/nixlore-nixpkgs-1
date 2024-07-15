From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kluctl: 2.22.1 -> 2.25.0
Date: Mon, 15 Jul 2024 14:58:33 +0000
Message-ID: <280260.rc1677973072@nixpkgs.nixlore.dev>
In-Reply-To: <280260.patch.8ab84eeae31d@nixpkgs.nixlore.dev>
References: <280260@nixpkgs.nixlore.dev> <280260.patch.8ab84eeae31d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/280260#discussion_r1677973072
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/cluster/kluctl/default.nix b/pkgs/applications/networking/cluster/kluctl/default.nix
> @@ -1,32 +1,41 @@
> [...]
>    passthru.tests.version = testers.testVersion {
>      package = kluctl;
>      version = "v${version}";
>    };
>  
>    postInstall = ''
>      mv $out/bin/{cmd,kluctl}
> +    wrapProgram $out/bin/kluctl --set KLUCTL_USE_SYSTEM_PYTHON 1 --prefix PATH : '${lib.makeBinPath buildInputs}'

```suggestion
    wrapProgram $out/bin/kluctl \
      --set KLUCTL_USE_SYSTEM_PYTHON 1 \
      --prefix PATH : '${lib.makeBinPath [ python ]}'
```
