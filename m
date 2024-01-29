From: "getchoo" <getchoo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ratchet: init at 0.7.0
Date: Mon, 29 Jan 2024 06:10:53 +0000
Message-ID: <282464.rc1469115669@nixpkgs.nixlore.dev>
In-Reply-To: <282464.patch.70f6c4bb307c@nixpkgs.nixlore.dev>
References: <282464@nixpkgs.nixlore.dev> <282464.patch.70f6c4bb307c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/282464#discussion_r1469115669
X-GitHub-Login: getchoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ra/ratchet/package.nix b/pkgs/by-name/ra/ratchet/package.nix
> @@ -0,0 +1,38 @@
> [...]
> +  ];
> +
> +  # skip tests that require network access
> +  checkFlags =
> +    let
> +      skippedTests = [ "TestResolve" ];
> +    in
> +    [ "-skip=^${builtins.concatStringsSep "$|^" skippedTests}$" ];

i don't think we need to be this careful with the regex, plus using two separate strings makes things a bit neater. the comment about network access should also only apply to the test it's referring to, not any test that may be skipped

```suggestion
  checkFlags =
    let
      skippedTests = [
        "TestResolve" # requires network access
      ];
    in
    [ "-skip" (lib.concatStringsSep "|" skippedTests) ];
```
