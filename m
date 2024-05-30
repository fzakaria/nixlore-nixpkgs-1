From: "getchoo" <getchoo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] commitlint-rs: init at 0.1.11
Date: Thu, 30 May 2024 07:38:50 +0000
Message-ID: <314696.rc1620153557@nixpkgs.nixlore.dev>
In-Reply-To: <314696.patch.04ed10af5996@nixpkgs.nixlore.dev>
References: <314696@nixpkgs.nixlore.dev> <314696.patch.04ed10af5996@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/314696#discussion_r1620153557
X-GitHub-Login: getchoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/co/commitlint-rs/package.nix b/pkgs/by-name/co/commitlint-rs/package.nix
> @@ -0,0 +1,30 @@
> [...]
> +    owner = "KeisukeYamashita";
> +    repo = pname;
> +    rev = "v${version}";
> +    sha256 = "sha256-FrYXEh75H0u1rE1YNDL/B1gMYMG43jPDJGUMv9y5/3g=";
> +  };
> +  cargoSha256 = "sha256-W6HkLCUoylgQQc2fFprmJeLH8KtpVUD4+BXWbNECVZ4=";
> +
> +  passthru.updateScript = nix-update-script {};

```suggestion
  passthru = {
    updateScript = nix-update-script { };
    tests.version = testers.testVersion {
      package = commitlint-rs;
    };
  };
```
it's good to have a test here
