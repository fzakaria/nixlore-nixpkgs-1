From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] seagoat: init at 0.50.1
Date: Wed, 08 Jan 2025 15:15:22 +0000
Message-ID: <325545.rc1907354128@nixpkgs.nixlore.dev>
In-Reply-To: <325545.patch.5a2a28b60963@nixpkgs.nixlore.dev>
References: <325545@nixpkgs.nixlore.dev> <325545.patch.5a2a28b60963@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/325545#discussion_r1907354128
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/se/seagoat/package.nix b/pkgs/by-name/se/seagoat/package.nix
> @@ -0,0 +1,59 @@
> [...]
> +  nativeCheckInputs = with python3Packages; [
> +    pytestCheckHook
> +    freezegun
> +    pytest-asyncio
> +    pytest-mock
> +    pytest-snapshot
> +  ];
> +

```suggestion
  preCheck = ''
    export HOME=$(mktemp -d)
    git init
  '';
```
