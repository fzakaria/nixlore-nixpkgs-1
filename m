From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] expand-response-params: Fix windows build
Date: Thu, 12 Sep 2024 16:11:09 +0000
Message-ID: <341299.rc1757180544@nixpkgs.nixlore.dev>
In-Reply-To: <341299.r2300816181@nixpkgs.nixlore.dev>
References: <341299@nixpkgs.nixlore.dev> <341299.r2300816181@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/341299#discussion_r1757180544
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/cc-wrapper/default.nix b/pkgs/build-support/cc-wrapper/default.nix
> @@ -733,7 +733,7 @@ stdenvNoCC.mkDerivation {
>  
>      # for substitution in utils.bash
>      # TODO(@sternenseemann): invent something cleaner than passing in "" in case of absence
> -    expandResponseParams = "${expand-response-params}/bin/expand-response-params";
> +    expandResponseParams = if (expand-response-params != "") then lib.getExe expand-response-params else "";

```suggestion
    expandResponseParams = lib.optionalString (expand-response-params != "") lib.getExe expand-response-params;
```
