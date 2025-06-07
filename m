From: "bpeetz" <bpeetz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] sharkey: init at 2025.4.3
Date: Sat, 07 Jun 2025 10:20:37 +0000
Message-ID: <411635.rc2133718960@nixpkgs.nixlore.dev>
In-Reply-To: <411635.patch.01971a632323@nixpkgs.nixlore.dev>
References: <411635@nixpkgs.nixlore.dev> <411635.patch.01971a632323@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/411635#discussion_r2133718960
X-GitHub-Login: bpeetz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sh/sharkey/package.nix b/pkgs/by-name/sh/sharkey/package.nix
> @@ -0,0 +1,155 @@
> [...]
> +  pname = "sharkey";
> +  version = "2025.4.2";
> +
> +  src = fetchFromGitLab {
> +    domain = "activitypub.software";
> +    owner = "TransFem-org";
> +    repo = finalAttrs.pname;
> +    rev = finalAttrs.version;

Using `tag` instead of `rev` makes it clearer, that this should fetch the rev specified by the reference in `refs/tags/` and not something else.
