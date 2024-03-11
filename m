From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lastversion, python3Packages.lastversion: init at 3.5.0
Date: Mon, 11 Mar 2024 01:44:29 +0000
Message-ID: <291176.rc1519054301@nixpkgs.nixlore.dev>
In-Reply-To: <291176.patch.a457d05aaa87@nixpkgs.nixlore.dev>
References: <291176@nixpkgs.nixlore.dev> <291176.patch.a457d05aaa87@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/291176#discussion_r1519054301
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/lastversion/default.nix b/pkgs/development/python-modules/lastversion/default.nix
> @@ -0,0 +1,113 @@
> [...]
> +      ];
> +    };
> +  };
> +
> +  meta = with lib; {
> +    description = "Find the latest release version of an arbitrary project";
> +    homepage = "https://github.com/dvershinin/lastversion";
> +    changelog = "https://github.com/dvershinin/lastversion/blob/master/CHANGELOG.md";

Usually we connect this to the current version or `src.rev`. After all, the idea is that the changelog reflects the current changes, while `master` can be way ahead.

```suggestion
    changelog = "https://github.com/dvershinin/lastversion/blob/${src.rev}/CHANGELOG.md";
```
