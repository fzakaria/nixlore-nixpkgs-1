From: "jlesquembre" <jlesquembre@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] clojure-lsp: 2023.08.06-00.28.06 -> 2024.04.22-11.50.26
Date: Fri, 21 Jun 2024 10:38:28 +0000
Message-ID: <310027.rc1648785635@nixpkgs.nixlore.dev>
In-Reply-To: <310027.patch.190c3792b9bd@nixpkgs.nixlore.dev>
References: <310027@nixpkgs.nixlore.dev> <310027.patch.190c3792b9bd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/310027#discussion_r1648785635
X-GitHub-Login: jlesquembre
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/misc/clojure-lsp/default.nix b/pkgs/development/tools/misc/clojure-lsp/default.nix
> @@ -12,23 +12,24 @@
> [...]
> -    sha256 = "c301821ac6914999a44f5c1cd371d46b248fe9a2e31d43a666d0bc2656cfdd78";
> +    sha256 = "sha256-dB16225A7L3nWplvqlal+5gho+LmqqVGPN9dfasKaPk=";
>    };
>  
>    extraNativeImageBuildArgs = [
>      "--no-fallback"
>      "--native-image-info"
> +    "--features=clj_easy.graal_build_time.InitClojureClasses"

Could you add a comment to clarify why that options is needed? Or at least a link to the upstream build script, that could help us in the future. (I guess this is the build script: https://github.com/clojure-lsp/clojure-lsp/blob/8ac7b42f6e4e8afb34bb7b669891f96a38653cb0/cli/build.clj#L137-L161
