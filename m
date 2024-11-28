From: "getchoo" <getchoo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] steamvr: init
Date: Thu, 28 Nov 2024 22:02:54 +0000
Message-ID: <341095.rc1862717162@nixpkgs.nixlore.dev>
In-Reply-To: <341095.patch.4c96e9ae8f6b@nixpkgs.nixlore.dev>
References: <341095@nixpkgs.nixlore.dev> <341095.patch.4c96e9ae8f6b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/341095#discussion_r1862717162
X-GitHub-Login: getchoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/st/steamctl/package.nix b/pkgs/by-name/st/steamctl/package.nix
> @@ -0,0 +1,37 @@
> [...]
> +  src = fetchFromGitHub {
> +    owner = "ValvePython";
> +    repo = "steamctl";
> +    rev = "refs/tags/v${version}";
> +    hash = "sha256-reNch5MP31MxyaeKUlANfizOXZXjtIDeSM1kptsWqkc=";
> +  };
> +
> +  build-system = with python3Packages; [ setuptools ];

```suggestion
  nativeBuildInputs = with python3Packages; [
    setuptoolsBuildHook
    pypaBuildHook
  ];

```
