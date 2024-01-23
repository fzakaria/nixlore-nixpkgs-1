From: "petrosagg" <petrosagg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] materialize: 0.17.0 -> 0.84.0
Date: Tue, 23 Jan 2024 11:40:42 +0000
Message-ID: <282699.rc1463146375@nixpkgs.nixlore.dev>
In-Reply-To: <282699.patch.571eb488bd2e@nixpkgs.nixlore.dev>
References: <282699@nixpkgs.nixlore.dev> <282699.patch.571eb488bd2e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/282699#discussion_r1463146375
X-GitHub-Login: petrosagg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/sql/materialize/default.nix b/pkgs/servers/sql/materialize/default.nix
> @@ -20,10 +25,10 @@ let
> [...]
> -    static = "./src/materialized/src/http/static";
> -    cssVendor = "./src/materialized/src/http/static/css/vendor";
> -    jsProdVendor = "./src/materialized/src/http/static/js/vendor";
> -    jsDevVendor = "./src/materialized/src/http/static-dev/js/vendor";
> +    static = "./src/http/static";
> +    cssVendor = "./src/http/static/css/vendor";
> +    jsProdVendor = "./src/http/static/js/vendor";
> +    jsDevVendor = "./src/http/static-dev/js/vendor";

These are the correct paths for the npm deps:

```suggestion
    static = "./src/environmentd/src/http/static";
    cssVendor = "./src/environmentd/src/http/static/css/vendor";
    jsProdVendor = "./src/environmentd/src/http/static/js/vendor";
    jsDevVendor = "./src/environmentd/src/http/static-dev/js/vendor";
```
