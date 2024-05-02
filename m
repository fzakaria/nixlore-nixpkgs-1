From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.attacut: init at 1.1.0-dev
Date: Thu, 02 May 2024 05:44:46 +0000
Message-ID: <307542.rc1587090403@nixpkgs.nixlore.dev>
In-Reply-To: <307542.patch.b7f4262d4070@nixpkgs.nixlore.dev>
References: <307542@nixpkgs.nixlore.dev> <307542.patch.b7f4262d4070@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/307542#discussion_r1587090403
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/attacut/default.nix b/pkgs/development/python-modules/attacut/default.nix
> @@ -0,0 +1,66 @@
> [...]
> +  pname = "attacut";
> +  version = "1.1.0-dev";
> +  pyproject = true;
> +
> +  src = fetchFromGitHub {
> +    owner = "PyThaiNLP";
> +    repo = "attacut";
> +    rev = "eec888f6e06ab756ba4d4e0aa9261e949f3516dd";

```suggestion
    rev = "refs/tags/v${version}";
```
There is no significant difference between the latest release tag and HEAD.
I think you should adopt the tag for maintainability.
https://github.com/PyThaiNLP/attacut/compare/v1.1.0-dev...eec888f6e06ab756ba4d4e0aa9261e949f3516dd
