From: "pcboy" <pcboy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python312Packages.textual: 0.86.1 -> 1.0.0
Date: Thu, 02 Jan 2025 08:43:59 +0000
Message-ID: <370103.rc1900648838@nixpkgs.nixlore.dev>
In-Reply-To: <370103.rc1900597002@nixpkgs.nixlore.dev>
References: <370103@nixpkgs.nixlore.dev> <370103.rc1900597002@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/370103#discussion_r1900648838
X-GitHub-Login: pcboy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/textual/default.nix b/pkgs/development/python-modules/textual/default.nix
> @@ -68,10 +69,16 @@ buildPythonPackage rec {
>    disabledTests = [
>      # Assertion issues
>      "test_textual_env_var"
> +    "test_cursor_page_down"
> +    "test_cursor_page_up"

Ah I got it. It's happening only with python313. `nix-build -A python313Packages.textual` actually gives me the same error. So I think these tests should be disabled at least on 313.
