From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] seagoat: init at 0.50.1
Date: Wed, 08 Jan 2025 14:51:25 +0000
Message-ID: <325545.rc1907306369@nixpkgs.nixlore.dev>
In-Reply-To: <325545.patch.5a2a28b60963@nixpkgs.nixlore.dev>
References: <325545@nixpkgs.nixlore.dev> <325545.patch.5a2a28b60963@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/325545#discussion_r1907306369
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/se/seagoat/package.nix b/pkgs/by-name/se/seagoat/package.nix
> @@ -0,0 +1,54 @@
> [...]
> +  src = fetchPypi {
> +    inherit pname version;
> +    hash = "sha256-WFAtMmRcoDMoy7TdbenXX4plzihmm7j4dc3yNszMGrM=";
> +  };
> +
> +  nativeCheckInputs = with python3Packages; [
> +    pytestCheckHook
> +  ];

```suggestion
  nativeCheckInputs = with python3Packages; [
    pytestCheckHook
    freezegun
    pytest-asyncio
    pytest-mock
    pytest-snapshot
  ];
```
