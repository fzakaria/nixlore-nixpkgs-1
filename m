From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ci/compare: Bring back nix stats comparison
Date: Tue, 01 Apr 2025 16:29:55 +0000
Message-ID: <395113.rc2023196980@nixpkgs.nixlore.dev>
In-Reply-To: <395113.patch.78e899234534@nixpkgs.nixlore.dev>
References: <395113@nixpkgs.nixlore.dev> <395113.patch.78e899234534@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/395113#discussion_r2023196980
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/ci/eval/compare/default.nix b/ci/eval/compare/default.nix
> @@ -123,9 +124,18 @@ let
> [...]
>      maintainers = builtins.toJSON maintainers;
>      passAsFile = [ "maintainers" ];
> +    env = {
> +      BEFORE_DIR = "${beforeResultDir}";
> +      AFTER_DIR = "${afterResultDir}";
> +    };
> +    # export BEFORE_DIR=${beforeResultDir}
> +    # export AFTER_DIR=${afterResultDir}

Dead code
