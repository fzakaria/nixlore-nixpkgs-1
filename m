From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] python312Packages.web3: 6.5.0 -> 7.2.0
Date: Thu, 16 Jan 2025 10:28:17 +0000
Message-ID: <373563.rc1918207756@nixpkgs.nixlore.dev>
In-Reply-To: <373563.patch.563e494e12e4@nixpkgs.nixlore.dev>
References: <373563@nixpkgs.nixlore.dev> <373563.patch.563e494e12e4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/373563#discussion_r1918207756
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pyunormalize/default.nix b/pkgs/development/python-modules/pyunormalize/default.nix
> @@ -0,0 +1,34 @@
> [...]
> +  pname = "pyunormalize";
> +  version = "16.0.0";
> +  pyproject = true;
> +
> +  src = fetchFromGitHub {
> +    owner = "mlodewijck";
> +    repo = pname;
> +    tag = "4b45c576567fb0293acb93a308c97cbaba3caa5f";

```suggestion
    rev = "4b45c576567fb0293acb93a308c97cbaba3caa5f";
```

However, as this package has no tags, you should use `fetchPypi`.
Maybe the tests won't be shipped in the archive, but at least the package will be able to be updated automatically by the bot.
