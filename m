From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] marcel: init at 0.22.2
Date: Sun, 17 Dec 2023 22:13:58 +0000
Message-ID: <267461.rc1429288244@nixpkgs.nixlore.dev>
In-Reply-To: <267461.patch.1b3b571e5327@nixpkgs.nixlore.dev>
References: <267461@nixpkgs.nixlore.dev> <267461.patch.1b3b571e5327@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/267461#discussion_r1429288244
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ma/marcel/package.nix b/pkgs/by-name/ma/marcel/package.nix
> @@ -0,0 +1,44 @@
> [...]
> +  };
> +
> +  propagatedBuildInputs = with python3.pkgs; [
> +    dill
> +    psutil
> +    bash
> +    setuptools
> +  ];

```suggestion
  propagatedBuildInputs = [
    bash
  ] ++ (with python3.pkgs; [
    dill
    psutil
    setuptools
  ]);
```
