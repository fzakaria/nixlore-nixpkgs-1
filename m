From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fastmcp: 2.7.0 -> 2.8.0
Date: Mon, 07 Jul 2025 22:44:20 +0000
Message-ID: <423284.rc2191125429@nixpkgs.nixlore.dev>
In-Reply-To: <423284.patch.ce6537ec0737@nixpkgs.nixlore.dev>
References: <423284@nixpkgs.nixlore.dev> <423284.patch.ce6537ec0737@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/423284#discussion_r2191125429
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/fastmcp/default.nix b/pkgs/development/python-modules/fastmcp/default.nix
> @@ -69,6 +69,11 @@ buildPythonPackage rec {
>    disabledTests = [
>      # AssertionError: assert 'INFO' == 'DEBUG'
>      "test_temporary_settings"
> +    # Permission denied: '/homeless-shelter'
> +    "test_oauth_literal_sets_up_oauth_shttp"
> +    "test_oauth_literal_pass_direct_to_transport"
> +    "test_oauth_literal_sets_up_oauth_sse"
> +    "test_oauth_literal_pass_direct_to_transport_sse"

Here, the software tries to write (or read) in the `$HOME` directory.
However, in the nix sandbox, by default, `$HOME` is set to `/homeless-shelter`, a non-writable folder`.

To circumvent this, you can add `writableTmpDirAsHomeHook` to `nativeCheckInputs`.
This hook will export the `$HOME` variable to some temporary writable directory.
