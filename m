From: "jcaesar" <jcaesar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rdkafka: use finalAttrs pattern
Date: Sun, 20 Oct 2024 06:27:50 +0000
Message-ID: <349913.rc1807664436@nixpkgs.nixlore.dev>
In-Reply-To: <349913.rc1807655789@nixpkgs.nixlore.dev>
References: <349913@nixpkgs.nixlore.dev> <349913.rc1807655789@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/349913#discussion_r1807664436
X-GitHub-Login: jcaesar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/rdkafka/default.nix b/pkgs/development/libraries/rdkafka/default.nix
> @@ -1,13 +1,13 @@
> [...]
>    pname = "rdkafka";
>    version = "2.5.3";
>  
>    src = fetchFromGitHub {
>      owner = "confluentinc";
>      repo = "librdkafka";
> -    rev = "v${version}";
> +    rev = "v${finalAttrs.version}";

Really, shouldn't that kind of thing be handled by some treewide automatic rewrites? Gonna cause a lot of review noise, I think.
