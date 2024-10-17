From: "GetPsyched" <GetPsyched@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pyflyby: init at 1.9.6
Date: Thu, 17 Oct 2024 12:10:10 +0000
Message-ID: <284453.rc1804668231@nixpkgs.nixlore.dev>
In-Reply-To: <284453.patch.1b212b8a10a5@nixpkgs.nixlore.dev>
References: <284453@nixpkgs.nixlore.dev> <284453.patch.1b212b8a10a5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/284453#discussion_r1804668231
X-GitHub-Login: GetPsyched
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/py/pyflyby/package.nix b/pkgs/by-name/py/pyflyby/package.nix
> @@ -0,0 +1,43 @@
> [...]
> +  pythonImportsCheck = [ "pyflyby" ];
> +
> +  meta = {
> +    description = "A set of productivity tools for Python";
> +    homepage = "https://github.com/deshaw/pyflyby";
> +    license = lib.licenses.mit;
> +    maintainers = with lib.maintainers; [ jfvillablanca ];
> +    mainProgram = "tidy-imports";

Uh, pretty sure `py` was the correct value for `mainProgram`.
```suggestion
    mainProgram = "py";
```

I'm not sure how many packages would conflict with that binary name, but Python doesn't so IMO it's fine to not rename it.
