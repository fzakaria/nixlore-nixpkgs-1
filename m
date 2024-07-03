From: "erictapen" <erictapen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.process-tests: optional ignore_case param to wait_for_strings
Date: Wed, 03 Jul 2024 14:33:43 +0000
Message-ID: <324348.rc1664298312@nixpkgs.nixlore.dev>
In-Reply-To: <324348.patch.e5d13765ec9c@nixpkgs.nixlore.dev>
References: <324348@nixpkgs.nixlore.dev> <324348.patch.e5d13765ec9c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/324348#discussion_r1664298312
X-GitHub-Login: erictapen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/process-tests/default.nix b/pkgs/development/python-modules/process-tests/default.nix
> @@ -15,6 +16,14 @@ buildPythonPackage rec {
>      hash = "sha256-5dV96nFhJR6RytuEvz7MhSdfsSH9R45Xn4AHd7HUJL0=";
>    };
>  
> +  patches = [
> +    (fetchpatch {
> +      # Add optional ignore_case param to wait_for_strings
> +      url = "https://github.com/ionelmc/python-process-tests/pull/7.diff";

```suggestion
      url = "https://github.com/ionelmc/python-process-tests/commit/236c3e83722a36eddb4abb111a2fcceb49cc9ab7.patch";
```
`fetchpatch` produces a fixed-output-derivation, which means that its result should never change. To ensure this, please use the link to the specific commit. The diff of PR # 7 can change, the specific commit can only vanish.
