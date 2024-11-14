From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pg-semver: init at 0.40.0
Date: Thu, 14 Nov 2024 18:44:34 +0000
Message-ID: <341014.rc1842733567@nixpkgs.nixlore.dev>
In-Reply-To: <341014.rc1835735678@nixpkgs.nixlore.dev>
References: <341014@nixpkgs.nixlore.dev> <341014.rc1835735678@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/341014#discussion_r1842733567
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/sql/postgresql/ext/pg-semver.nix b/pkgs/servers/sql/postgresql/ext/pg-semver.nix
> @@ -0,0 +1,35 @@
> [...]
> +    hash = "sha256-9f+QuGupjTUK3cQk7DFDrL7MOIwDE9SAUyVZ9RfrdDM=";
> +  };
> +
> +  installPhase = ''
> +    install -D -t $out/lib src/semver${postgresql.dlSuffix}
> +    install -D semver.control -t $out/share/postgresql/extension
> +    install -D sql/* -t $out/share/postgresql/semver
> +  '';

@grgi #344039 has now reached master. Could you rebase this PR and take advance of the much easier `installPhase` via `buildPostgresqlExtension`?
