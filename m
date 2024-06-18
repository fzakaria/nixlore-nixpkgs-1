From: "vbgl" <vbgl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/16] build-support/ocaml: deprecate minimumOCamlVersion
Date: Tue, 18 Jun 2024 04:36:43 +0000
Message-ID: <319907.rc1643758174@nixpkgs.nixlore.dev>
In-Reply-To: <319907@nixpkgs.nixlore.dev>
References: <319907@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/319907#discussion_r1643758174
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/ocaml-modules/ocaml-syntax-shims/default.nix b/pkgs/development/ocaml-modules/ocaml-syntax-shims/default.nix
> @@ -11,6 +9,8 @@ buildDunePackage rec {
>      sha256 = "1j7848khli4p7j8i2kmnvhdnhcwhy3zgdpf5ds5ic30ax69y3cl9";
>    };
>  
> +  minimalOCamlVersion = "4.02.3";
> +
>    useDune2 = true;

```suggestion
```

Since you are causing a large rebuild, you should clean a bit more (remove this noisy `useDune2`). Also, I’m not sure it is interesting to set `minimaOCamlVersion` to a value that is already the minimal version supported by `buildDunePackage`.
