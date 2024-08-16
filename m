From: "hsjobeki" <hsjobeki@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] doc: document pkgs.python3packages.toPythonModule
Date: Fri, 16 Aug 2024 08:05:54 +0000
Message-ID: <333450.rc1719505300@nixpkgs.nixlore.dev>
In-Reply-To: <333450.rc1718185500@nixpkgs.nixlore.dev>
References: <333450@nixpkgs.nixlore.dev> <333450.rc1718185500@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/333450#discussion_r1719505300
X-GitHub-Login: hsjobeki
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/python/python-packages-base.nix b/pkgs/development/interpreters/python/python-packages-base.nix
> @@ -61,7 +61,43 @@ let
> [...]
> +    # Type
> +    ```
> +    derivation -> derivation
> +    ```
> +
> +    # Example
> +    :::{.example}
> +    ## Using `toPythonModule` to provide `home-assistant` as a library to a python script.

I cannot really follow why homeassistant is complex to use. It might be complex to package, but that doesn't matter for this example right? 

```
pkgs.python3Packages.toPythonModule pkgs.home-assistant
-> 
lib/python3.12/site-packages/homeassistant
```


```
pkgs.python3Packages.toPythonModule pkgs.opencv
-> 
lib/ ??? nothing here.
```

if opencv requires to use an `override { enablePython = true; pythonPackages = pkgs.python312Packages; }`, why is this easier?

Maybe we can find something that doesn't require override.
