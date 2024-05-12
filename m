From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/phpfpm: quote string config values
Date: Sun, 12 May 2024 14:37:33 +0000
Message-ID: <310616.rc1597650159@nixpkgs.nixlore.dev>
In-Reply-To: <310616.rc1597578124@nixpkgs.nixlore.dev>
References: <310616@nixpkgs.nixlore.dev> <310616.rc1597578124@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/310616#discussion_r1597650159
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-servers/phpfpm/default.nix b/nixos/modules/services/web-servers/phpfpm/default.nix
> @@ -10,6 +10,8 @@ let
>    toStr = value:
>      if true == value then "yes"
>      else if false == value then "no"
> +    # escape according to https://www.php.net/manual/en/function.parse-ini-file.php
> +    else if isString value then ''"${escape [ "\"" "\\" "$" ] value}"''

Curiously, the variable will not get interpolated when there is any prefix:

```nix
phpEnv = {
  test1 = "$2y$10$test1";
  test2 = "a$2y$10$test2";
  test3 = " $2y$10$test3";
  test4 = "$2y$10$test4 ";
  test5 = "$2y$10$test5 a";
};
```


```
test1=
test2=a$2y$10$test2
test3= $2y$10$test3
test4=
test5=
test6=$2y$10$test6
```
