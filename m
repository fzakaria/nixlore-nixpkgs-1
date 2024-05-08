From: "4evy" <4evy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] keto: init at 0.13.0-alpha.0
Date: Wed, 08 May 2024 16:15:34 +0000
Message-ID: <310141.rc1594293840@nixpkgs.nixlore.dev>
In-Reply-To: <310141.r2046093448@nixpkgs.nixlore.dev>
References: <310141@nixpkgs.nixlore.dev> <310141.r2046093448@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/310141#discussion_r1594293840
X-GitHub-Login: 4evy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ke/keto/default.nix b/pkgs/by-name/ke/keto/default.nix
> @@ -0,0 +1,32 @@
> [...]
> +    "-X github.com/ory/keto/internal/driver/config.Commit=c75695837f170334b526359f28967aa33d61bce6"
> +  ];
> +
> +  meta = with lib; {
> +    description = "ORY Keto, the open source access control server";
> +    homepage = "https://www.ory.sh/keto/";
> +    license = licenses.asl20;
> +    maintainers = with maintainers; [ mrmebelman ];

```suggestion
  meta = {
    description = "ORY Keto, the open source access control server";
    homepage = "https://www.ory.sh/keto/";
    license = lib.licenses.asl20;
    maintainers = with lib.maintainers; [ mrmebelman ];
```

using `with` is discouraged, please take a look at https://nix.dev/guides/best-practices#with-scopes and #293767
