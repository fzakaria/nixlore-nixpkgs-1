From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] shaka-packager: 2.6.1 -> 3.2.0
Date: Mon, 15 Apr 2024 18:45:54 +0000
Message-ID: <301846.rc1566285452@nixpkgs.nixlore.dev>
In-Reply-To: <301846.patch.c7592b7125b4@nixpkgs.nixlore.dev>
References: <301846@nixpkgs.nixlore.dev> <301846.patch.c7592b7125b4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/301846#discussion_r1566285452
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/video/shaka-packager/default.nix b/pkgs/applications/video/shaka-packager/default.nix
> @@ -1,62 +1,59 @@
> [...]
> -  src = fetchurl {
> -    url = "https://github.com/shaka-project/shaka-packager/releases/download/v${finalAttrs.version}/${source.filename}";
> -    inherit (source) hash;
> +  version = "3.0.4";
> +
> +  src = fetchFromGitHub {
> +    owner = "shaka-project";
> +    repo = finalAttrs.pname;

```suggestion
    repo = "shaka-packager";
```
that's wrong, the value is always this
