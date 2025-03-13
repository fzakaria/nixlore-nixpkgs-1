From: "osbm" <osbm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] python3Packages.unsloth: init at 2025.4.1
Date: Thu, 13 Mar 2025 23:19:33 +0000
Message-ID: <388735.rc1994419632@nixpkgs.nixlore.dev>
In-Reply-To: <388735.patch.81b8490b10cb@nixpkgs.nixlore.dev>
References: <388735@nixpkgs.nixlore.dev> <388735.patch.81b8490b10cb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/388735#discussion_r1994419632
X-GitHub-Login: osbm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/unsloth-zoo/default.nix b/pkgs/development/python-modules/unsloth-zoo/default.nix
> @@ -0,0 +1,70 @@
> [...]
> +
> +  src = fetchFromGitHub {
> +    repo = "unsloth-zoo";
> +    # owner = "unslothai";
> +    # rev = "31fce522e291e95c3829dc8cc8ac29e03e6c0580";
> +    # sha256 = "sha256-GGh5B1JF+Q0nRhpUqq7EkwN8X55dUtcZ1/9nmyYpmfQ=";
> +    # For patching the requirement for deprecated protobuf<4
> +    owner = "hoh";

Depending on your fork for this would be unnecessary, you can just use `postPatch` after `src`:
```
postPatch = ''
  substituteInPlace pyproject.toml \
      --replace-fail "protobuf<4.0.0" "protobuf"
'';
```
