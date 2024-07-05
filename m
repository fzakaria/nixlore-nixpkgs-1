From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ocamlPackages.gitlab: init at 0.1.8
Date: Fri, 05 Jul 2024 22:40:32 +0000
Message-ID: <324790.rc1667193452@nixpkgs.nixlore.dev>
In-Reply-To: <324790.patch.c1ee3e7ed5ea@nixpkgs.nixlore.dev>
References: <324790@nixpkgs.nixlore.dev> <324790.patch.c1ee3e7ed5ea@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/324790#discussion_r1667193452
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/ocaml-modules/gitlab/unix.nix b/pkgs/development/ocaml-modules/gitlab/unix.nix
> @@ -0,0 +1,44 @@
> [...]
> +buildDunePackage {
> +  pname = "gitlab-unix";
> +  inherit (gitlab) version src;
> +
> +  minimalOCamlVersion = "4.08";
> +
> +  postPatch = ''
> +    substituteInPlace unix/dune --replace 'gitlab bytes' 'gitlab'

```suggestion
    substituteInPlace unix/dune --replace-fail "gitlab bytes" "gitlab"
```

`--replace` is deprecated. Likely should be: `--replace-fail`

Also I'd prefer if you used `"` instead of \' because the string uses `''`.
