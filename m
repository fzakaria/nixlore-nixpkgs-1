From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Reapply "build(deps): bump cachix/install-nix-action from 30 to 31"
Date: Wed, 19 Mar 2025 19:23:28 +0000
Message-ID: <391347.rc2004129535@nixpkgs.nixlore.dev>
In-Reply-To: <391347.patch.5b578b0679e2@nixpkgs.nixlore.dev>
References: <391347@nixpkgs.nixlore.dev> <391347.patch.5b578b0679e2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/391347#discussion_r2004129535
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/ci/eval/compare/default.nix b/ci/eval/compare/default.nix
> @@ -71,7 +71,9 @@ let
>      getLabels
>      ;
>  
> -  getAttrs = dir: builtins.fromJSON (builtins.readFile "${dir}/outpaths.json");
> +  getAttrs =
> +    dir:
> +    builtins.fromJSON (builtins.unsafeDiscardStringContext (builtins.readFile "${dir}/outpaths.json"));

```suggestion
  getAttrs =
    dir:
    let
      raw = builtins.readFile "${dir}/outpaths.json";
      # The file contains Nix paths; we need to ignore them for evaluation purposes,
      # else there will be a "is not allowed to refer to a store path" error.
      data = builtins.unsafeDiscardStringContext raw;
    in
    builtins.fromJSON data;
```

I think it's worth adding a small note about this and why it's here.
