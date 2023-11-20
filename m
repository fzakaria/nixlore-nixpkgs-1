From: "Lillecarl" <Lillecarl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] aws2cli: fix urllib3 build
Date: Mon, 20 Nov 2023 16:15:21 +0000
Message-ID: <268590.rc1399441570@nixpkgs.nixlore.dev>
In-Reply-To: <268590.rc1399305303@nixpkgs.nixlore.dev>
References: <268590@nixpkgs.nixlore.dev> <268590.rc1399305303@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/268590#discussion_r1399441570
X-GitHub-Login: Lillecarl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/admin/awscli2/default.nix b/pkgs/tools/admin/awscli2/default.nix
> @@ -21,6 +21,7 @@ let
>        });
>        urllib3 = prev.urllib3.overridePythonAttrs (prev: {
>          format = "setuptools";
> +        pyproject = null;

"adds the pyproject option that conflicts with format, where pyproject = true is equivalent to format = "pyproject""
We weren't using pyproject previously, that changed here https://github.com/NixOS/nixpkgs/commit/322442238cd7bed899e774f25b62c305fc9dc519. Are you certain we wanna change from setuptools to pyproject?
