From: "WolfangAukang" <WolfangAukang@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] awscli2: override version of old python pkgs too
Date: Mon, 20 Nov 2023 14:59:40 +0000
Message-ID: <267878.rc1399328229@nixpkgs.nixlore.dev>
In-Reply-To: <267878.rc1397310928@nixpkgs.nixlore.dev>
References: <267878@nixpkgs.nixlore.dev> <267878.rc1397310928@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/267878#discussion_r1399328229
X-GitHub-Login: WolfangAukang
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/admin/awscli2/default.nix b/pkgs/tools/admin/awscli2/default.nix
> @@ -14,12 +14,14 @@ let
> [...]
> +        version = "0.17.21";
>          src = prev.src.override {
>            version = "0.17.21";
>            hash = "sha256-i3zml6LyEnUqNcGsQURx3BbEJMlXO+SSa1b/P10jt68=";
>          };
>        });
>        urllib3 = prev.urllib3.overridePythonAttrs (prev: {
> +        version = "1.26.18";

@andrevmatos The fix being proposed to solve the assertion issue is incorrect. Please check https://github.com/NixOS/nixpkgs/pull/254136. `format = "setuptools";` should be replaced with `pyproject = true;` and `setuptools` must be added to `nativeBuildInputs`.
