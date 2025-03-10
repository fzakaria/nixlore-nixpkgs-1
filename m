From: "cryptoluks" <cryptoluks@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] semgrep-search: init at 1.1.0
Date: Mon, 10 Mar 2025 10:49:50 +0000
Message-ID: <385804.rc1987045329@nixpkgs.nixlore.dev>
In-Reply-To: <385804.rc1985853687@nixpkgs.nixlore.dev>
References: <385804@nixpkgs.nixlore.dev> <385804.rc1985853687@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/385804#discussion_r1987045329
X-GitHub-Login: cryptoluks
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -4914,6 +4914,8 @@ with pkgs;
>    semgrep = python3.pkgs.toPythonApplication python3.pkgs.semgrep;
>    inherit (semgrep.passthru) semgrep-core;
>  
> +  semgrep-search = python3.pkgs.toPythonApplication python3.pkgs.semgrep-search;
> +

Thanks for the hint. This got me thinking that the tool should be used as an end-user-only package anyway. Therefore, I have now used `buildPythonApplication` and moved it from `pkgs/development/python-modules/semgrep-search/default.nix` to `pkgs/by-name/se/semgrep-search/package.nix`.

Please let me know if there is anything I messed up in this transition or anything else I can improve.
