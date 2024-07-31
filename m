From: "emilytrau" <emilytrau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] ghidra-extensions.ret-sync: init at unstable-2024-05-29
Date: Wed, 31 Jul 2024 23:31:47 +0000
Message-ID: <315672.rc1699211138@nixpkgs.nixlore.dev>
In-Reply-To: <315672.patch.acc5bfc38dbc@nixpkgs.nixlore.dev>
References: <315672@nixpkgs.nixlore.dev> <315672.patch.acc5bfc38dbc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/315672#discussion_r1699211138
X-GitHub-Login: emilytrau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/ghidra/extensions/lightkeeper/default.nix b/pkgs/tools/security/ghidra/extensions/lightkeeper/default.nix
> @@ -0,0 +1,29 @@
> [...]
> +  version = "1.1.0";
> +
> +  src = fetchFromGitHub {
> +    owner = "WorksButNotTested";
> +    repo = "lightkeeper";
> +    rev = "1.1.0";
> +    sha256 = "sha256-S8yNn56A2CvrIBsq0RoBx0qOjrYDZSv1IVTxGmlL4Js=";
> +  };

```suggestion
buildGhidraExtension rec {
  pname = "lightkeeper";
  version = "1.1.0";

  src = fetchFromGitHub {
    owner = "WorksButNotTested";
    repo = "lightkeeper";
    rev = version;
    hash = "sha256-S8yNn56A2CvrIBsq0RoBx0qOjrYDZSv1IVTxGmlL4Js=";
  };
```
