From: "eljamm" <eljamm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] omnom: 0.3.0 -> 0.4.0; nixos/omnom: fix module
Date: Wed, 21 May 2025 21:55:59 +0000
Message-ID: <409314.rc2101236601@nixpkgs.nixlore.dev>
In-Reply-To: <409314.rc2100939360@nixpkgs.nixlore.dev>
References: <409314@nixpkgs.nixlore.dev> <409314.rc2100939360@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/409314#discussion_r2101236601
X-GitHub-Login: eljamm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/omnom.nix b/nixos/modules/services/misc/omnom.nix
> @@ -104,14 +104,6 @@ in
> [...]
>                };
> -              root = lib.mkOption {
> -                type = lib.types.path;
> -                default = "${cfg.dataDir}/static/data";
> -                defaultText = lib.literalExpression ''
> -                  "''${config.services.omnom.dataDir}/static/data"
> -                '';
> -                description = "Where the snapshots are saved.";

> shouldn't there be a warning that this was removed.

I suppose the way to do this would be to use [mkRemovedOptionModule](https://github.com/NixOS/nixpkgs/blob/85c96a8e9054c4c13b1048d3accda61bbec37ee6/lib/modules.nix#L1487), but it apparently doesn't work with submodules since I get this on evaluation:

```shellSession
error: evaluation aborted with the following error message: 'cannot find attribute 'services.omnom.settings.storage.root''
```

Whereas I expect it to give the message with the `replacementInstructions`:

```shellSession
error: The option `services.omnom.settings.storage.root' can no longer be used since it's been removed. The storage.root setting has been removed, upstream.
```
