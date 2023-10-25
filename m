From: "vbgl" <vbgl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] coqPackages.iris-named-props: new expression
Date: Wed, 25 Oct 2023 06:15:39 +0000
Message-ID: <263100.rc1371207817@nixpkgs.nixlore.dev>
In-Reply-To: <263100.patch.79493e2cb27b@nixpkgs.nixlore.dev>
References: <263100@nixpkgs.nixlore.dev> <263100.patch.79493e2cb27b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/263100#discussion_r1371207817
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/coq-modules/iris-named-props/default.nix b/pkgs/development/coq-modules/iris-named-props/default.nix
> @@ -0,0 +1,20 @@
> [...]
> +  defaultVersion = with lib.versions; lib.switch coq.version [
> +    { case = range "8.16" "8.18";  out = "2023-08-14"; }
> +  ] null;
> +  release."2023-08-14".sha256 = "sha256-gu9qOdHO0qJ2B9Y9Vf66q08iNJcfuECJO66fizFB08g=";
> +  releaseRev = v: lib.switch v [
> +    { case = "2023-08-14";
> +      out  = "ca1871dd33649f27257a0fbf94076acc80ecffbc"; }
> +  ] null;

```suggestion
  release."2023-08-14".rev = "ca1871dd33649f27257a0fbf94076acc80ecffbc";
```
