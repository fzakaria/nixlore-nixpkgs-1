From: "RossSmyth" <RossSmyth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] ociTools: rework OCI image building
Date: Thu, 13 Nov 2025 15:43:45 +0000
Message-ID: <390624.rc2523970391@nixpkgs.nixlore.dev>
In-Reply-To: <390624.patch.69308a87138a@nixpkgs.nixlore.dev>
References: <390624@nixpkgs.nixlore.dev> <390624.patch.69308a87138a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/390624#discussion_r2523970391
X-GitHub-Login: RossSmyth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/oci/default.nix b/pkgs/build-support/oci/default.nix
> @@ -0,0 +1,234 @@
> [...]
> +          directory = "oci";
> +          tarball = "oci-archive";
> +        };
> +        skopeoOutputFormat =
> +          skopeoOutputFormats."${outputFormat}"
> +            or (throw "`outputFormat` must be one of: ${lib.concatStringsSep ", " (lib.attrNames skopeoOutputFormats)}");
> +      in
> +      stdenvNoCC.mkDerivation {

Shouldn't put that function call here. The `constructDrv` attribute set above does this for you in a proper fixed-point way. 
```suggestion
      {
```
