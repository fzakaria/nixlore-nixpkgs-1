From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] glance: init at 0.3.0
Date: Sun, 12 May 2024 11:39:24 +0000
Message-ID: <310955.rc1597619339@nixpkgs.nixlore.dev>
In-Reply-To: <310955.rc1597550929@nixpkgs.nixlore.dev>
References: <310955@nixpkgs.nixlore.dev> <310955.rc1597550929@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/310955#discussion_r1597619339
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gl/glance/package.nix b/pkgs/by-name/gl/glance/package.nix
> @@ -0,0 +1,24 @@
> [...]
> +
> +buildGoModule rec {
> +  pname = "glance";
> +  version = "0.3.0";
> +
> +  src = fetchFromGitHub {
> +    owner = "glanceapp";
> +    repo = pname;

I don't think its an anti-pattern, but `buildXPackage (rec {` is. `buildGoPackage` doesn't support the new function passing style but if it did this would be more of an issue.
