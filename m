From: "999eagle" <999eagle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/matrix-synapse: Add UNIX domain socket listener support
Date: Mon, 05 Feb 2024 08:32:53 +0000
Message-ID: <286172.rc1477821188@nixpkgs.nixlore.dev>
In-Reply-To: <286172.patch.91d9c159da33@nixpkgs.nixlore.dev>
References: <286172@nixpkgs.nixlore.dev> <286172.patch.91d9c159da33@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/286172#discussion_r1477821188
X-GitHub-Login: 999eagle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/matrix/synapse.nix b/nixos/modules/services/matrix/synapse.nix
> @@ -105,6 +105,13 @@ let
>          SYSLOG_IDENTIFIER = logName;
>        };
>      });
> +
> +  toIntBase8 = str:
> +    lib.pipe str [

```suggestion
  toIntBase8 = str:
    if str == null then null else
    lib.pipe str [
```

Without this, `apply` for the `mode` will fail with "cannot coerce null to a string".
