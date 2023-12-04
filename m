From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tftui: init at v0.9
Date: Mon, 04 Dec 2023 20:59:23 +0000
Message-ID: <272013.rc1414489085@nixpkgs.nixlore.dev>
In-Reply-To: <272013.patch.06c75518399b@nixpkgs.nixlore.dev>
References: <272013@nixpkgs.nixlore.dev> <272013.patch.06c75518399b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/272013#discussion_r1414489085
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/tf/tftui/package.nix b/pkgs/by-name/tf/tftui/package.nix
> @@ -0,0 +1,49 @@
> [...]
> +  pyproject = true;
> +
> +  src = fetchFromGitHub {
> +    owner = "idoavrah";
> +    repo = "terraform-tui";
> +    rev = "refs/tags/${tag}";
> +    hash = "sha256-7nNR9mueSEoO1sNxazyL4ViiO7e0vlGSINCCyaU/f1s=";
> +  };

If you accept the suggestion, bring to this `let` the `pname`, `version` and `src`:

```suggestion
let
  pname = "tftui";
  version = "0.9";
  src = fetchFromGitHub {
    owner = "idoavrah";
    repo = "terraform-tui";
    rev = "refs/tags/v${version}";
    hash = "sha256-7nNR9mueSEoO1sNxazyL4ViiO7e0vlGSINCCyaU/f1s=";
  };
in
python3.pkgs.buildPythonApplication rec {
  inherit pname version src;
  pyproject = true;
```
