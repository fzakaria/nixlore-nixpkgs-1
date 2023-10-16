From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] auto-epp: init at 1.2.1
Date: Mon, 16 Oct 2023 17:38:39 +0000
Message-ID: <261378.rc1361038445@nixpkgs.nixlore.dev>
In-Reply-To: <261378.r1680570706@nixpkgs.nixlore.dev>
References: <261378@nixpkgs.nixlore.dev> <261378.r1680570706@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/261378#discussion_r1361038445
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/system/auto-epp/default.nix b/pkgs/tools/system/auto-epp/default.nix
> @@ -0,0 +1,30 @@
> [...]
> +  src = fetchFromGitHub {
> +    owner = "jothi-prasath";
> +    repo = "auto-epp";
> +    rev = "refs/tags/v${version}";
> +    hash = "sha256-7sI8K+7ZAdzBN/XOzYQQZ1f9t+fFo6fcXYzX6abNyQ8=";
> +  };
> +
> +  buildInputs = [ pkgs.python3 ];

I'm not entirely convinced this is supposed to be a normal `buildInputs`. I think maybe it should be wrapped somehow?

```suggestion
  buildInputs = [ python3 ];
```
