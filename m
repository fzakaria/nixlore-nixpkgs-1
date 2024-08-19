From: "eljamm" <eljamm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mailsy: init at 5.0.0
Date: Mon, 19 Aug 2024 19:02:40 +0000
Message-ID: <332859.rc1722227179@nixpkgs.nixlore.dev>
In-Reply-To: <332859.patch.53798727067f@nixpkgs.nixlore.dev>
References: <332859@nixpkgs.nixlore.dev> <332859.patch.53798727067f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/332859#discussion_r1722227179
X-GitHub-Login: eljamm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ma/mailsy/package.nix b/pkgs/by-name/ma/mailsy/package.nix
> @@ -0,0 +1,32 @@
> [...]
> +
> +  npmDepsHash = "sha256-ljmqNmLvRHPdsKyOdDfECBXHTIExM6nPZF45lqV+pDM=";
> +
> +  npmFlags = ["--legacy-peer-deps"];
> +
> +  dontNpmBuild = true;
> +
> +  patches = [./fix-file-lookup.patch];

The patch is pretty simple, so we can just do this instead:

```suggestion
  postPatch = ''
    substituteInPlace utils/index.js \
      --replace-fail 'dirname, "../data/account.json"' 'process.cwd(), "account.json"' \
      --replace-fail 'dirname, "../data/email.html"' 'process.cwd() + "email.html"'
  '';
```
