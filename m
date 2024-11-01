From: "tobim" <tobim@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zeekscript: mark as broken
Date: Fri, 01 Nov 2024 08:01:04 +0000
Message-ID: <352796.rc1825557382@nixpkgs.nixlore.dev>
In-Reply-To: <352796.rc1825527638@nixpkgs.nixlore.dev>
References: <352796@nixpkgs.nixlore.dev> <352796.rc1825527638@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/352796#discussion_r1825557382
X-GitHub-Login: tobim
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

It doesn't. The current development snapshot is compatible, but no release yet. And updating the package for that is essentially a rewrite.
