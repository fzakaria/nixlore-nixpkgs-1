From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nabi: 1.0.0 -> 1.0.1
Date: Sun, 23 Mar 2025 15:30:04 +0000
Message-ID: <392355.rc2009146113@nixpkgs.nixlore.dev>
In-Reply-To: <392355.patch.cb034500d90d@nixpkgs.nixlore.dev>
References: <392355@nixpkgs.nixlore.dev> <392355.patch.cb034500d90d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/392355#discussion_r2009146113
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/na/nabi/package.nix b/pkgs/by-name/na/nabi/package.nix
> @@ -1,34 +1,46 @@
> [...]
> -    url = "https://storage.googleapis.com/google-code-archive-downloads/v2/code.google.com/nabi/nabi-${version}.tar.gz";
> -    sha256 = "0craa24pw7b70sh253arv9bg9sy4q3mhsjwfss3bnv5nf0xwnncw";
> +  src = fetchFromGitHub {
> +    owner = "libhangul";
> +    repo = "nabi";
> +    tag = "nabi-${version}";
> +    hash = "sha256-C6K8sXVCGf45VZtGSCB5emFzZPV21kG9JxAwBHRiFsY=";
>    };

```suggestion
  };

  postPatch = ''
    patchShebangs ./autogen.sh
  '';
```
