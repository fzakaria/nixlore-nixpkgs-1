From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pkgs.formats: pkgs.formats version of lib.generators.toINIWithGlobalSection
Date: Sun, 11 Feb 2024 22:50:38 +0000
Message-ID: <286399.rc1485681256@nixpkgs.nixlore.dev>
In-Reply-To: <286399.patch.8b2d86b982c5@nixpkgs.nixlore.dev>
References: <286399@nixpkgs.nixlore.dev> <286399.patch.8b2d86b982c5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/286399#discussion_r1485681256
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/pkgs-lib/tests/formats.nix b/pkgs/pkgs-lib/tests/formats.nix
> @@ -31,12 +28,61 @@ let
> [...]
> +    name = "pass-${name}";
> +    path = runDiff "test-format-${name}" (format.generate "test-format-${name}" (mergeInput name format input)) expected;
> +  };
> +
> +  # use this function to assert that a type check must fail
> +  # note that as per 352e7d330a26 and 352e7d330a26 the type checking of attrsets and lists are not strict
> +  # this means that the code below needs to properly merge the module type definition and also evaluate the (lazy) return value
> +  shouldFail = format: input: name:

```suggestion
  shouldFail = { format, input }: name:
```

Same here
