From: "alejo7797" <alejo7797@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] regina-normal: init at 7.4.1
Date: Mon, 20 Oct 2025 18:14:36 +0000
Message-ID: <423945.rc2445761401@nixpkgs.nixlore.dev>
In-Reply-To: <423945.patch.41d01e430f91@nixpkgs.nixlore.dev>
References: <423945@nixpkgs.nixlore.dev> <423945.patch.41d01e430f91@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/423945#discussion_r2445761401
X-GitHub-Login: alejo7797
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -15853,6 +15853,8 @@ self: super: with self; {
>  
>    regex = callPackage ../development/python-modules/regex { };
>  
> +  regina-normal = toPythonModule (pkgs.regina-normal.override { python3 = python; });

```suggestion
  regina = toPythonModule (pkgs.regina-normal.override { python3 = python; });
```

Should the Python module be simply `regina`? Following https://pypi.org/project/regina/.
