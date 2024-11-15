From: "getchoo" <getchoo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] porn-vault: init at 0.30.0-rc.11
Date: Fri, 15 Nov 2024 00:57:34 +0000
Message-ID: <355785.rc1843060270@nixpkgs.nixlore.dev>
In-Reply-To: <355785.patch.dbfde9db1c4f@nixpkgs.nixlore.dev>
References: <355785@nixpkgs.nixlore.dev> <355785.patch.dbfde9db1c4f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355785#discussion_r1843060270
X-GitHub-Login: getchoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/po/porn-vault/package.nix b/pkgs/by-name/po/porn-vault/package.nix
> @@ -0,0 +1,103 @@
> [...]
> +    src = fetchFromGitLab {
> +      owner = "porn-vault";
> +      repo = "izzy";
> +      rev = version;
> +      hash = "sha256-UauA5mZi5a5QF7d17pKSzvyaWbeSuFjBrXEAxR3wNkk=";
> +    };
> +
> +    cargoHash = "sha256-y0bV83bnuSALwvRD8ztOiBE6LSg3Hx6HKSjvQPEkvIQ=";

```suggestion
    cargoLock.lockFile = ./Cargo.lock;
```
We can also avoid needing to update this hash along with the lockfile, as we're vendoring it here in nixpkgs anyways
