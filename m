From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.torcheval: init at 0.0.7
Date: Fri, 31 Jan 2025 23:11:10 +0000
Message-ID: <376129.rc1938076969@nixpkgs.nixlore.dev>
In-Reply-To: <376129.rc1938033610@nixpkgs.nixlore.dev>
References: <376129@nixpkgs.nixlore.dev> <376129.rc1938033610@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/376129#discussion_r1938076969
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/torcheval/torchtnt-nightly.nix b/pkgs/development/python-modules/torcheval/torchtnt-nightly.nix
> @@ -0,0 +1,57 @@
> [...]
> +
> +  # https://pypi.org/project/torchtnt/ mentions Python >=3.7
> +  disabled = pythonOlder "3.7";
> +
> +  src = fetchFromGitHub {
> +    owner = "pytorch";
> +    repo = "tnt";
> +    rev = "d37cd25";

Yes, in those cases you should use Pypi.
Unfortunately, the pypi archives often do not come with the tests.

- Add a comment before `src = fetchPypi` saying that the GH repo does not have tags
- Add
```nix
# The pypi archive has no tests
doCheck = false;
```
- If you can, open an issue upstream asking for a tag/release.
