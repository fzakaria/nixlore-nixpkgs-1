From: "getchoo" <getchoo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] bun: init configHook & fetchDeps
Date: Mon, 27 Jan 2025 05:20:45 +0000
Message-ID: <376299.rc1929996045@nixpkgs.nixlore.dev>
In-Reply-To: <376299.patch.b9418dc9e318@nixpkgs.nixlore.dev>
References: <376299@nixpkgs.nixlore.dev> <376299.patch.b9418dc9e318@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/376299#discussion_r1929996045
X-GitHub-Login: getchoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/bu/bun/hooks/default.nix b/pkgs/by-name/bu/bun/hooks/default.nix
> @@ -0,0 +1,86 @@
> [...]
> +          name = "${pname}-bun-deps";
> +
> +          nativeBuildInputs = [
> +            cacert
> +            jq
> +            moreutils
> +            bun
> +          ] ++ args'.nativeBuildInputs;

```suggestion
          ] ++ args'.nativeBuildInputs or [ ];
```
This will fail by default, as most people will not pass this argument
