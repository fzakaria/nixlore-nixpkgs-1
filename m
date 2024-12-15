From: "fidgetingbits" <fidgetingbits@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Correct password option docs and add related tests
Date: Sun, 15 Dec 2024 03:45:01 +0000
Message-ID: <310484.rc1885476899@nixpkgs.nixlore.dev>
In-Reply-To: <310484.rc1880134448@nixpkgs.nixlore.dev>
References: <310484@nixpkgs.nixlore.dev> <310484.rc1880134448@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/310484#discussion_r1885476899
X-GitHub-Login: fidgetingbits
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/config/users-groups.nix b/nixos/modules/config/users-groups.nix
> @@ -53,37 +53,80 @@ let
>          "*"    # password unset
>        ]);
>  
> +  overrideOrderMutable = ''
> +    {option}`initialHashedPassword` -> {option}`initialPassword` ->
> +    {option}`hashedPassword` -> {option}`password`

Thanks for catching that!
