From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] protege: init at 5.6.4
Date: Mon, 03 Jun 2024 16:33:31 +0000
Message-ID: <316647.rc1624752110@nixpkgs.nixlore.dev>
In-Reply-To: <316647.patch.d5e6d0c0fb7f@nixpkgs.nixlore.dev>
References: <316647@nixpkgs.nixlore.dev> <316647.patch.d5e6d0c0fb7f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/316647#discussion_r1624752110
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pr/protege/package.nix b/pkgs/by-name/pr/protege/package.nix
> @@ -0,0 +1,93 @@
> [...]
> +, maven
> +}:
> +
> +let
> +  mvn = maven.override { jdk = jdk11; };
> +
> +  pname = "protege";
> +  version = "5.6.4";

Also, personally, I don't think that using `let in` just to avoid a `rec` is so required here, as all of these attributes are used eventually in the final function arguments. `let in` is useful if you have many computations to perform with Nix, and you don't want tiny Nix variable renamings to affect the environment of the build. Here, it is not the case.

I'd even go as far as:

```nix
(maven.override { jdk = jdk11; }).buildMavenPackage rec {
  pname = "proegege";
  version = "5.6.4";
  # ...

  meta = {# ...
  };
}
