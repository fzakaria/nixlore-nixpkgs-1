From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] protege: init at 5.6.4
Date: Sun, 02 Jun 2024 11:51:54 +0000
Message-ID: <316647.rc1623393752@nixpkgs.nixlore.dev>
In-Reply-To: <316647.patch.d5e6d0c0fb7f@nixpkgs.nixlore.dev>
References: <316647@nixpkgs.nixlore.dev> <316647.patch.d5e6d0c0fb7f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/316647#discussion_r1623393752
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pr/protege/package.nix b/pkgs/by-name/pr/protege/package.nix
> @@ -0,0 +1,104 @@
> [...]
> +  version = "5.6.4";
> +  mvn = maven.override { jdk = jdk11; };
> +
> +  # Build a platform-independent core from which we can derive platform-specific
> +  # directory layouts, so that optimized binary caches can de-duplicate it
> +  # effectively.
> +  protege-build = mvn.buildMavenPackage {
> +    pname = "${pname}-build";

Do not parameterize pname:

```suggestion
    pname = "protege-build";
```
