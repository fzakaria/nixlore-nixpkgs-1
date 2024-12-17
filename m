From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python312Packages.azure-mgmt-reservations: remove msrestazure dependency
Date: Tue, 17 Dec 2024 08:04:15 +0000
Message-ID: <362150.rc1888058294@nixpkgs.nixlore.dev>
In-Reply-To: <362150.patch.bf2b5c745b0c@nixpkgs.nixlore.dev>
References: <362150@nixpkgs.nixlore.dev> <362150.patch.bf2b5c745b0c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/362150#discussion_r1888058294
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/azure-mgmt-reservations/default.nix b/pkgs/development/python-modules/azure-mgmt-reservations/default.nix
> @@ -2,40 +2,40 @@
> [...]
> +
> +  dependencies = [
>      msrest
> -    msrestazure
>      azure-common
>      azure-mgmt-core
> +    typing-extensions
>    ];

```suggestion
  ] ++ lib.optionals (pythonOlder "3.8") [ typing-extensions ];
```

see https://github.com/Azure/azure-sdk-for-python/blob/azure-mgmt-reservations_2.3.0/sdk/reservations/azure-mgmt-reservations/setup.py#L76
