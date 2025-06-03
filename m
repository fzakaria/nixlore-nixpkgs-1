From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] google-cloud-sdk: 2nd fix for pyopenssl
Date: Tue, 03 Jun 2025 15:37:23 +0000
Message-ID: <413332.rc2124270337@nixpkgs.nixlore.dev>
In-Reply-To: <413332.rc2123394439@nixpkgs.nixlore.dev>
References: <413332@nixpkgs.nixlore.dev> <413332.rc2123394439@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/413332#discussion_r2124270337
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/admin/google-cloud-sdk/default.nix b/pkgs/tools/admin/google-cloud-sdk/default.nix
> @@ -25,12 +25,15 @@ let
>    pythonCustom = python3.override {
>      self = pythonCustom;
>      packageOverrides = _: super: {
> +      # include a compatible pyopenssl version: https://github.com/NixOS/nixpkgs/issues/379291
> +      # remove ASAP: https://github.com/googleapis/google-api-python-client/issues/2554

The same link also appears above `pythonCustom`.
