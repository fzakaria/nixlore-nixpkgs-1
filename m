From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] lib/types: add `record` (simplified submodule)
Date: Thu, 10 Oct 2024 16:39:16 +0000
Message-ID: <334680.rc1795780899@nixpkgs.nixlore.dev>
In-Reply-To: <334680.rc1791675603@nixpkgs.nixlore.dev>
References: <334680@nixpkgs.nixlore.dev> <334680.rc1791675603@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/334680#discussion_r1795780899
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/types/record.nix b/lib/types/record.nix
> @@ -0,0 +1,124 @@
> [...]
> +          throw "In field ${lib.escapeNixIdentifier name} records do not support options with `apply`"
> +        else if value ? readOnly then
> +          throw "In field ${lib.escapeNixIdentifier name} records do not support options with `readOnly`"
> +        else
> +          value
> +      );
> +      fields' = checkFields fields;
> +      # TODO: should we also check optionalFields have no default?

I agree a `mkField` would make sense to further de-couple records from modules. This would also allow fields to declare whether they are optional, rather than having a separate `optionalFields` argument.
