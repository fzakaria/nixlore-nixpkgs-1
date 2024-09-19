From: "Steinhagen" <Steinhagen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kubetui: init at 1.5.3
Date: Thu, 19 Sep 2024 07:30:52 +0000
Message-ID: <342818.rc1766309979@nixpkgs.nixlore.dev>
In-Reply-To: <342818.patch.c4fc0521a90c@nixpkgs.nixlore.dev>
References: <342818@nixpkgs.nixlore.dev> <342818.patch.c4fc0521a90c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/342818#discussion_r1766309979
X-GitHub-Login: Steinhagen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ku/kubetui/package.nix b/pkgs/by-name/ku/kubetui/package.nix
> @@ -0,0 +1,31 @@
> [...]
> +    repo = "kubetui";
> +    rev = "refs/tags/v${version}";
> +    hash = "sha256-0K0h/MaQClJDqgF0qQO2INb+hpzxfSikAti+751MX/8=";
> +  };
> +
> +  cargoHash = "sha256-kfAErXqjdLn2jaCtr+eI0+0v4TcE8Hpx0DDECnuYp5w=";
> +
> +  doCheck = false;

Rather than completely disable testing, wouldn't it be better to just disable the failing test case?

```
  checkFlags = [
    "--skip=workers::kube::store::tests::kubeconfigからstateを生成"
  ];
```
