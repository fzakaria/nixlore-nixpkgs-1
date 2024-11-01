From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zeekscript: mark as broken
Date: Fri, 01 Nov 2024 07:37:05 +0000
Message-ID: <352796.rc1825527638@nixpkgs.nixlore.dev>
In-Reply-To: <352796.patch.839921d80508@nixpkgs.nixlore.dev>
References: <352796@nixpkgs.nixlore.dev> <352796.patch.839921d80508@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/352796#discussion_r1825527638
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/zeekscript/default.nix b/pkgs/tools/security/zeekscript/default.nix
> @@ -36,5 +36,7 @@ python3.pkgs.buildPythonApplication rec {
>      changelog = "https://github.com/zeek/zeekscript/blob/v${version}/CHANGES";
>      license = licenses.bsd3;
>      maintainers = with maintainers; [ fab tobim ];
> +    # Incompatible with tree-sitter > 0.21.
> +    broken = true;

Perhaps an update to 1.2.9 could help.

https://github.com/zeek/zeekscript/blob/a35664f7f7c61f65093f11681b8b86911fd6ea9d/setup.py#L83
