From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xeus-zmq: 1.3.0 -> 3.1.0
Date: Fri, 27 Jun 2025 21:27:40 +0000
Message-ID: <389393.rc2172894840@nixpkgs.nixlore.dev>
In-Reply-To: <389393.patch.eb3dfef93cc1@nixpkgs.nixlore.dev>
References: <389393@nixpkgs.nixlore.dev> <389393.patch.eb3dfef93cc1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/389393#discussion_r2172894840
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/xe/xeus-zmq/package.nix b/pkgs/by-name/xe/xeus-zmq/package.nix
> @@ -5,22 +5,23 @@
> [...]
> +  version = "3.1.0";
>  
>    src = fetchFromGitHub {
>      owner = "jupyter-xeus";
> -    repo = "xeus-zmq";
> -    rev = "${version}";
> -    hash = "sha256-CrFb0LDb6akCfFnwMSa4H3D3A8KJx9Kiejw6VeV3IDs=";
> +    repo = finalAttrs.pname;

```suggestion
    repo = "xeus-zmq";
```

`finalAttrs.pname` is very much an anti-pattern.
