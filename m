From: "Prince213" <Prince213@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hours: init at 0.5.0
Date: Sun, 06 Apr 2025 12:40:34 +0000
Message-ID: <396527.rc2030141081@nixpkgs.nixlore.dev>
In-Reply-To: <396527.patch.283d2c569c8b@nixpkgs.nixlore.dev>
References: <396527@nixpkgs.nixlore.dev> <396527.patch.283d2c569c8b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/396527#discussion_r2030141081
X-GitHub-Login: Prince213
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ho/hours/package.nix b/pkgs/by-name/ho/hours/package.nix
> @@ -0,0 +1,31 @@
> [...]
> +buildGoModule (finalAttrs: {
> +  pname = "hours";
> +  version = "0.5.0";
> +
> +  src = fetchFromGitHub {
> +    owner = "dhth";
> +    repo = "hours";
> +    tag = "v${finalAttrs.version}";

I believe this is an anti-pattern, see https://github.com/NixOS/nixpkgs/issues/310373.  It's better to just use `rec` and `version`.
