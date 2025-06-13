From: "yzx9" <yzx9@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] s-search: init at 0.7.2
Date: Fri, 13 Jun 2025 01:53:42 +0000
Message-ID: <416090.rc2144056326@nixpkgs.nixlore.dev>
In-Reply-To: <416090.rc2143089987@nixpkgs.nixlore.dev>
References: <416090@nixpkgs.nixlore.dev> <416090.rc2143089987@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/416090#discussion_r2144056326
X-GitHub-Login: yzx9
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/s-/s-search/package.nix b/pkgs/by-name/s-/s-search/package.nix
> @@ -0,0 +1,41 @@
> [...]
> +    repo = "s";
> +    rev = "v${finalAttrs.version}";
> +    hash = "sha256-cu2XGA5rRO+cHZ9QkJvMBjbxNZigxsx12ziCJG1LCQs=";
> +  };
> +
> +  vendorHash = "sha256-0E/9fONanSxb2Tv5wKIpf1J/A6Hdge23xy3r6pFyV9E=";
> +
> +  nativeInstallCheckInputs = [

Thanks for the review! I forgot `doInstallCheck` is only enabled by default for Python.
I fixed it by switching to `passthru.tests.version`, since `versionCheckHook` fails due to the program requires `sh` to be available in `PATH`
