From: "hraban" <hraban@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] newlisp: init at 10.7.5
Date: Mon, 28 Oct 2024 19:39:40 +0000
Message-ID: <326778.rc1819650690@nixpkgs.nixlore.dev>
In-Reply-To: <326778.patch.3c406f13b521@nixpkgs.nixlore.dev>
References: <326778@nixpkgs.nixlore.dev> <326778.patch.3c406f13b521@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/326778#discussion_r1819650690
X-GitHub-Login: hraban
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ne/newlisp/package.nix b/pkgs/by-name/ne/newlisp/package.nix
> @@ -0,0 +1,47 @@
> [...]
> +}:
> +
> +stdenv.mkDerivation (finalAttrs: {
> +  pname = "newlisp";
> +  version = "10.7.5";
> +
> +  src = fetchurl {
> +    url = "https://www.newlisp.org/downloads/newlisp-${finalAttrs.version}.tgz";

I love the use of finalAttrs.version but note that it will always fail the embedded hash here, unless you allow overriding that, too. Which is probably overkill since it's easier for anyone who wants a different version to just bring their own src and inject that, but it's worth noting that this doesn't actually have the effect it suggests it will.
