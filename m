From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python3Packages.laspy: Add fast lazrs backend
Date: Sat, 12 Jul 2025 18:39:43 +0000
Message-ID: <423671.rc2202866340@nixpkgs.nixlore.dev>
In-Reply-To: <423671.rc2202707360@nixpkgs.nixlore.dev>
References: <423671@nixpkgs.nixlore.dev> <423671.rc2202707360@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/423671#discussion_r2202866340
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/laspy/default.nix b/pkgs/development/python-modules/laspy/default.nix
> @@ -4,35 +4,37 @@
> [...]
>    ];
>  
>    nativeCheckInputs = [ pytestCheckHook ];
>  
>    pythonImportsCheck = [
>      "laspy"
> -    "laszip"
> +    "lazrs"

`laspy` supports multiple backends and detects them dynamically. We check their importability to make sure they are all working.

I added a comment.
