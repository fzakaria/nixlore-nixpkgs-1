From: "vbgl" <vbgl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] coqPackages.elm-extraction: init at 0.1.0
Date: Thu, 18 Jul 2024 12:49:49 +0000
Message-ID: <326305.rc1682781171@nixpkgs.nixlore.dev>
In-Reply-To: <326305.patch.2a6802e59615@nixpkgs.nixlore.dev>
References: <326305@nixpkgs.nixlore.dev> <326305.patch.2a6802e59615@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/326305#discussion_r1682781171
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/coq-modules/elm-extraction/default.nix b/pkgs/development/coq-modules/elm-extraction/default.nix
> @@ -0,0 +1,31 @@
> [...]
> +  domain = "github.com";
> +
> +  inherit version;
> +  defaultVersion = with versions; switch [coq.coq-version metacoq.version] [
> +    { cases = ["8.17" "1.3.1-8.17"]; out = "0.1.0"; }
> +    { cases = ["8.18" "1.3.1-8.18"]; out = "0.1.0"; }
> +    { cases = ["8.19" "1.3.1-8.19"]; out = "0.1.0"; }
> +  ] null;

This case analysis looks very convoluted. Why do you check the version of `metacoq`? Do you need to consider four cases when there are only two outcomes?
