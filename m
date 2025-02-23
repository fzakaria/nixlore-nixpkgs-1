From: "lblasc" <lblasc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python313Packages.pyopenssl: 24.3.0 -> 25.0.0
Date: Sun, 23 Feb 2025 08:04:34 +0000
Message-ID: <383868.rc1966701419@nixpkgs.nixlore.dev>
In-Reply-To: <383868.rc1966693855@nixpkgs.nixlore.dev>
References: <383868@nixpkgs.nixlore.dev> <383868.rc1966693855@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/383868#discussion_r1966701419
X-GitHub-Login: lblasc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/admin/google-cloud-sdk/default.nix b/pkgs/tools/admin/google-cloud-sdk/default.nix
> @@ -21,7 +21,20 @@
> [...]
> +  python' = python.override {
> +    self = python';
> +    packageOverrides = final: prev: {
> +      pyopenssl = prev.pyopenssl.overridePythonAttrs (o: {
> +        patches = [
> +          # fix for oauth2client used by google-cloud-sdk
> +          # see: https://github.com/googleapis/google-api-python-client/issues/2554
> +          ./revert-1374-Remove-APIs-that-have-been-deprecated-for-a-year.patch

I've oppened the separate [PR](https://github.com/NixOS/nixpkgs/pull/384452) for google-cloud-sdk - targeting master.
