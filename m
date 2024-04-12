From: "imincik" <imincik@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] tegola: 0.19.0 -> 0.20.0
Date: Fri, 12 Apr 2024 14:24:46 +0000
Message-ID: <302483.rc1562627804@nixpkgs.nixlore.dev>
In-Reply-To: <302483.patch.ac9cc54ca011@nixpkgs.nixlore.dev>
References: <302483@nixpkgs.nixlore.dev> <302483.patch.ac9cc54ca011@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/302483#discussion_r1562627804
X-GitHub-Login: imincik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/te/tegola/package.nix b/pkgs/by-name/te/tegola/package.nix
> @@ -0,0 +1,52 @@
> [...]
> +    inherit version;
> +
> +    src = "${src}/ui";
> +
> +    npmDepsHash = "sha256-rhUdWt1X5/F0uvT8gI1T9ei6Y+HK1tKj2fuTKlMAwJk=";
> +
> +    postPatch = ''
> +      cp ${./package-lock.json} package-lock.json

What about 

```suggestion
      cp ${src}/ui/package-lock.json package-lock.json
```

and remove `package-lock.json` file from nixpkgs package.
