From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python312Packages.nexusformat: init at 1.0.6
Date: Thu, 22 Aug 2024 10:07:46 +0000
Message-ID: <336081.rc1726762114@nixpkgs.nixlore.dev>
In-Reply-To: <336081.patch.c9da362b459e@nixpkgs.nixlore.dev>
References: <336081@nixpkgs.nixlore.dev> <336081.patch.c9da362b459e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/336081#discussion_r1726762114
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/nexusformat/default.nix b/pkgs/development/python-modules/nexusformat/default.nix
> @@ -0,0 +1,57 @@
> [...]
> +    scipy
> +  ];
> +
> +  nativeCheckInputs = [ pytest ];
> +
> +  checkPhase = ''
> +    pytest
> +  '';

```suggestion
  nativeCheckInputs = [ pytestCheckHook ];
```
Could you please use `pytestCheckHook` instead?
https://github.com/NixOS/nixpkgs/blob/master/doc/languages-frameworks/python.section.md#using-pytestcheckhook-using-pytestcheckhook
