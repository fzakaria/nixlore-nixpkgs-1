From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] extract_otp_secrets: init at 2.11.0 + dependencies
Date: Wed, 09 Jul 2025 16:50:23 +0000
Message-ID: <423777.rc2195497204@nixpkgs.nixlore.dev>
In-Reply-To: <423777.patch.5638c458ef84@nixpkgs.nixlore.dev>
References: <423777@nixpkgs.nixlore.dev> <423777.patch.5638c458ef84@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/423777#discussion_r2195497204
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ex/extract_otp_secrets/package.nix b/pkgs/by-name/ex/extract_otp_secrets/package.nix
> @@ -0,0 +1,89 @@
> [...]
> +pyPkgs.buildPythonApplication rec {
> +  pname = "extract_otp_secrets";
> +  version = "2.10.1";
> +  pyproject = true;
> +
> +  src = fetchFromGitHub {
> +    owner = "scito";
> +    repo = pname;

Repo and program names don't always match: a repo can either mark just a target it applies too (like https://github.com/catppuccin/nvim) or is a monorepo, containing lots of stuff (https://github.com/slint-ui/slint)
```suggestion
    repo = "extract_otp_secrets";
```
