From: "jopejoe1" <jopejoe1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] ocamlPackages: fix eval and let ci check that it still evals
Date: Mon, 13 Oct 2025 12:55:37 +0000
Message-ID: <406555.rc2426273182@nixpkgs.nixlore.dev>
In-Reply-To: <406555.rc2426189917@nixpkgs.nixlore.dev>
References: <406555@nixpkgs.nixlore.dev> <406555.rc2426189917@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/406555#discussion_r2426273182
X-GitHub-Login: jopejoe1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/ocaml-modules/kafka/lwt.nix b/pkgs/development/ocaml-modules/kafka/lwt.nix
> @@ -7,23 +7,19 @@
> [...]
>  
> -lib.throwIf (lib.versionAtLeast ocaml.version "5.0")
> -  "kafka_lwt is not available for OCaml ${ocaml.version}"
> +buildDunePackage {
> +  pname = "kafka_lwt";
>  
> -  buildDunePackage
> -  {

No that got somehow lost/forgotten at some point.
