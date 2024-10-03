From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] darwin: change the SDK pattern, update the SDKs, and update source releases
Date: Thu, 03 Oct 2024 23:21:42 +0000
Message-ID: <346043.rc1786935000@nixpkgs.nixlore.dev>
In-Reply-To: <346043.patch.092b50a92c5b@nixpkgs.nixlore.dev>
References: <346043@nixpkgs.nixlore.dev> <346043.patch.092b50a92c5b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/346043#discussion_r1786935000
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/stdenv/darwin/default.nix b/pkgs/stdenv/darwin/default.nix
> @@ -204,6 +213,138 @@ let
> [...]
> +  allDeps =
> +    checkFn: sets:
> +    let
> +      sets' = mergeAttrsList sets;
> +      result = lib.all checkFn (lib.attrValues sets');
> +      resultDetails = lib.mapAttrs (_: checkFn) sets';
> +    in
> +    lib.traceIf (!result) (lib.deepSeq resultDetails resultDetails) result;

The assertions are later. The trace is a debug tool to dump the results when the assertion fails.
