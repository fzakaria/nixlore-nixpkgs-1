From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python312Packages.mlflow: 2.14.3 -> 2.16.2
Date: Mon, 07 Oct 2024 15:26:19 +0000
Message-ID: <347104.rc1790441935@nixpkgs.nixlore.dev>
In-Reply-To: <347104.patch.8e03a09b7606@nixpkgs.nixlore.dev>
References: <347104@nixpkgs.nixlore.dev> <347104.patch.8e03a09b7606@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/347104#discussion_r1790441935
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/mlflow-server/default.nix b/pkgs/servers/mlflow-server/default.nix
> @@ -1,36 +1,41 @@
> [...]
> -        from gunicorn.app.wsgiapp import run
> -        if __name__ == '__main__':
> -          sys.argv[0] = re.sub(r'(-script\.pyw|\.exe)?$', ''', sys.argv[0])
> -          sys.exit(run())
> +    postPatch =
> +      (old.postPatch or "")
> +      + ''
> +        substituteInPlace mlflow/utils/process.py --replace \

```suggestion
        substituteInPlace mlflow/utils/process.py --replace-fail \
```
