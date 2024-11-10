From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pg-semver: init at 0.40.0
Date: Sun, 10 Nov 2024 16:39:03 +0000
Message-ID: <341014.rc1835736216@nixpkgs.nixlore.dev>
In-Reply-To: <341014.rc1835735678@nixpkgs.nixlore.dev>
References: <341014@nixpkgs.nixlore.dev> <341014.rc1835735678@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/341014#discussion_r1835736216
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

Instead of adjusting the `installPhase` let's just wait another few days for #344039 to reach master: https://nixpk.gs/pr-tracker.html?pr=344039.

Then we don't need that whole thing anymore anyway.
