From: "getchoo" <getchoo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] hyfetch: 1.4.11 -> 1.99.0; use modern standards
Date: Thu, 24 Oct 2024 20:07:33 +0000
Message-ID: <350800.rc1815636553@nixpkgs.nixlore.dev>
In-Reply-To: <350800.patch.f625128f925e@nixpkgs.nixlore.dev>
References: <350800@nixpkgs.nixlore.dev> <350800.patch.f625128f925e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/350800#discussion_r1815636553
X-GitHub-Login: getchoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/hy/hyfetch/package.nix b/pkgs/by-name/hy/hyfetch/package.nix
> @@ -1,23 +1,23 @@
> [...]
> -    hash = "sha256-xzN/tbS5BUvpKeozesE99gNp3NRDjvf4Qx7BHLc4svo=";
> +    hash = "sha256-GL1/V+LgSXJ4b28PfinScDrJhU9VDa4pVi24zWEzbAk=";
>    };
>  
> -  propagatedBuildInputs = with python3.pkgs; [
> -    typing-extensions
> +  dependencies = with python3Packages; [
>      setuptools

Misread and thought this was `format = "other";` for the first review, *oops*

`setuptools` [should be in `build-system`](https://nixos.org/manual/nixpkgs/stable/#buildpythonpackage-parameters)
