From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.flask-mail: disable broken tests
Date: Fri, 18 Oct 2024 14:25:19 +0000
Message-ID: <349408.rc1806594805@nixpkgs.nixlore.dev>
In-Reply-To: <349408.patch.cdfb779caa8c@nixpkgs.nixlore.dev>
References: <349408@nixpkgs.nixlore.dev> <349408.patch.cdfb779caa8c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/349408#discussion_r1806594805
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/flask-mail/default.nix b/pkgs/development/python-modules/flask-mail/default.nix
> @@ -31,6 +31,13 @@ buildPythonPackage rec {
>  
>    nativeCheckInputs = [ pytestCheckHook ];
>  
> +  # Broken by fix for CVE-2023-27043.
> +  # Reported upstream in https://github.com/pallets-eco/flask-mail/issues/233.
> +  disabledTests = [
> +    "test_unicode_sender_tuple"

```suggestion
  disabledTests = [
    # Broken by fix for CVE-2023-27043.
    # Reported upstream in https://github.com/pallets-eco/flask-mail/issues/233
    "test_unicode_sender_tuple"
```
otherwise clicking the links on github does not work. Also putting the comments right next to the tests makes sure, that if ever any other test is added the comment is still correct.
