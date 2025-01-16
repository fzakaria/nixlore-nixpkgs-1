From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] python312Packages.web3: 6.5.0 -> 7.2.0
Date: Thu, 16 Jan 2025 10:26:42 +0000
Message-ID: <373563.rc1918205398@nixpkgs.nixlore.dev>
In-Reply-To: <373563.patch.563e494e12e4@nixpkgs.nixlore.dev>
References: <373563@nixpkgs.nixlore.dev> <373563.patch.563e494e12e4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/373563#discussion_r1918205398
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pyunormalize/default.nix b/pkgs/development/python-modules/pyunormalize/default.nix
> @@ -0,0 +1,34 @@
> [...]
> +buildPythonPackage rec {
> +  pname = "pyunormalize";
> +  version = "16.0.0";
> +  pyproject = true;
> +
> +  src = fetchFromGitHub {
> +    owner = "mlodewijck";
> +    repo = pname;

```suggestion
    repo = "pyunormalize";
```
Do not use `pname` as it can lead to some (silent) issues when eventually renaming the package.
