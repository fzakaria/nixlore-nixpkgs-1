From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nf-core: init at 2.12.1
Date: Tue, 06 Aug 2024 17:03:36 +0000
Message-ID: <286496.rc1705862492@nixpkgs.nixlore.dev>
In-Reply-To: <286496.patch.9522662d2d4e@nixpkgs.nixlore.dev>
References: <286496@nixpkgs.nixlore.dev> <286496.patch.9522662d2d4e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/286496#discussion_r1705862492
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/nf/nf-core/package.nix b/pkgs/by-name/nf/nf-core/package.nix
> @@ -0,0 +1,4 @@
> +{ python3Packages }:
> +
> +with python3Packages;

with is pretty discouraged, see https://nix.dev/guides/best-practices#with-scopes 

```suggestion
python3Packages.toPythonApplication python3Packages.nf-core;
```
