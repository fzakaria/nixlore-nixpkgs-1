From: "h0nIg" <h0nIg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] google-cloud-sdk: 2nd fix for pyopenssl
Date: Tue, 03 Jun 2025 11:07:24 +0000
Message-ID: <413332.rc2123476335@nixpkgs.nixlore.dev>
In-Reply-To: <413332.rc2123394439@nixpkgs.nixlore.dev>
References: <413332@nixpkgs.nixlore.dev> <413332.rc2123394439@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/413332#discussion_r2123476335
X-GitHub-Login: h0nIg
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

i want to include both, the main nixpkgs issue which links to all PR's and the upstream issue, so the connections are clear
