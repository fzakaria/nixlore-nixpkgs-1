From: "andrevmatos" <andrevmatos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] awscli2: override version of old python pkgs too
Date: Fri, 17 Nov 2023 15:23:01 +0000
Message-ID: <267878.rc1397480183@nixpkgs.nixlore.dev>
In-Reply-To: <267878.rc1397310928@nixpkgs.nixlore.dev>
References: <267878@nixpkgs.nixlore.dev> <267878.rc1397310928@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/267878#discussion_r1397480183
X-GitHub-Login: andrevmatos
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

Also, maybe a `rec` could help ensure the `version` property and the one inside `src.override` are the same?
