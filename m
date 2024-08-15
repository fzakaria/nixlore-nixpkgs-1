From: "MatthewCroughan" <MatthewCroughan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] trivial-builders: init addTmateBreakpoint
Date: Thu, 15 Aug 2024 18:35:41 +0000
Message-ID: <334924.rc1718834566@nixpkgs.nixlore.dev>
In-Reply-To: <334924.rc1718824747@nixpkgs.nixlore.dev>
References: <334924@nixpkgs.nixlore.dev> <334924.rc1718824747@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/334924#discussion_r1718834566
X-GitHub-Login: MatthewCroughan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/trivial-builders/test/default.nix b/pkgs/build-support/trivial-builders/test/default.nix
> @@ -33,4 +33,5 @@ recurseIntoAttrs {
>      inherit (references) samples;
>    };
>    writeTextFile = callPackage ./write-text-file.nix {};
> +  addTmateBreakpoint = callPackage ./addTmateBreakpoint.nix {};

We could re-override the attrs to make it no longer a FOD, and maybe look for some log lines, and grep them to ensure that `tmate` was spawned. I'm not sure how to do this with the trivial-builders testing infrastructure though, as I don't think there's a way of doing "golden testing", i.e checking output matches an expected string. I'm not sure how to best implement this, suggestions definitely welcome.
