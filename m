From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Set pname, version and name correctly in buildFHSEnvBubblewrap
Date: Sun, 29 Oct 2023 05:12:24 +0000
Message-ID: <262506.rc1375370175@nixpkgs.nixlore.dev>
In-Reply-To: <262506.patch.5ab4b6890d56@nixpkgs.nixlore.dev>
References: <262506@nixpkgs.nixlore.dev> <262506.patch.5ab4b6890d56@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/262506#discussion_r1375370175
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/build-fhsenv-bubblewrap/default.nix b/pkgs/build-support/build-fhsenv-bubblewrap/default.nix
> @@ -27,11 +27,22 @@
> [...]
>  assert (pname != null || version != null) -> (name == null && pname != null); # You must declare either a name or pname + version (preferred).
>  
>  with builtins;
>  let
> -  pname = if args ? name && args.name != null then args.name else args.pname;
> +  pnameAndVersion =
> +  if args ? pname && args.pname != null then {
> +    pname = args.pname;

Nit:

```suggestion
    inherit (args) pname;
```
