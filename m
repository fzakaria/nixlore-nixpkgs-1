From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] lib/types: add `record` (simplified submodule)
Date: Thu, 09 Jan 2025 17:07:45 +0000
Message-ID: <334680.rc1909177643@nixpkgs.nixlore.dev>
In-Reply-To: <334680.rc1791675603@nixpkgs.nixlore.dev>
References: <334680@nixpkgs.nixlore.dev> <334680.rc1791675603@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/334680#discussion_r1909177643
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

I added `lib.fields` (`lib/fields.nix`) to host a `mkField` function, although maybe it'd be better to just have `mkField` in `lib/options.nix`?
