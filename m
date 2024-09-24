From: "Myaats" <Myaats@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/services.snapserver: remove `with lib;`
Date: Tue, 24 Sep 2024 15:25:01 +0000
Message-ID: <339099.rc1773586458@nixpkgs.nixlore.dev>
In-Reply-To: <339099.patch.60e8c03c9bb2@nixpkgs.nixlore.dev>
References: <339099@nixpkgs.nixlore.dev> <339099.patch.60e8c03c9bb2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/339099#discussion_r1773586458
X-GitHub-Login: Myaats
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/audio/snapserver.nix b/nixos/modules/services/audio/snapserver.nix
> @@ -30,43 +27,43 @@ let
> [...]
> +        lib.optionalString (val != null) (prefix + "${val}");
>        flatten = key: value:
>          "&${key}=${value}";
>      in
>        "--stream.stream=\"${opt.type}://" + os opt.location + "?" + os' "name=" name
>          + os' "&sampleformat=" opt.sampleFormat + os' "&codec=" opt.codec
> -        + concatStrings (mapAttrsToList flatten opt.query) + "\"";
> +        + lib.concatStrings (lib.mapAttrsToList lib.flatten opt.query) + "\"";

This is a regression, it was supposed to be `flatten` from the let expression over on line 33, instead of `lib.flatten`.
