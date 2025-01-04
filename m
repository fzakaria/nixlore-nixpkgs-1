From: "kalekseev" <kalekseev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] postgresql: improve fake pg_config in default output
Date: Sat, 04 Jan 2025 18:52:24 +0000
Message-ID: <341421.c2571382126@nixpkgs.nixlore.dev>
In-Reply-To: <341421@nixpkgs.nixlore.dev>
References: <341421@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/341421#issuecomment-2571382126
X-GitHub-Login: kalekseev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Are you sure it returned the right path, though?

100%. I used this derivation 

```
  anon = stdenv.mkDerivation rec {
    pname = "postgresql_anonymizer";
    version = "1.1.0";

    src = fetchFromGitLab {
      owner = "dalibo";
      repo = pname;
      rev = version;
      sha256 = "sha256-7QUKrTzifBc0wtW2yn2zlST+LXqGvkdNxgXCDKVC3Eo=";
    };

    buildInputs = [ postgresql_15 ];

    installPhase = ''
      install -D -t $out/bin bin/pg_dump_anon.sh
      install -D -t $out/lib anon.so
      install -D -t $out/share/postgresql/extension/anon anon/*
      install -D -t $out/share/postgresql/extension anon.control
    '';
  };
  postgresql_with_extensions = postgresql_15.withPackages (
    p: [ anon ]
  );
```

And sharedir was `/nix/store/c3xkibcraisd2yrs7h9wa1skg4d2h4w4-postgresql-and-plugins-15.7/share/` that contained postgresql/extension/anon 

> Since we have this extension in nixpkgs, can we fix that in ext/anonymizer.nix somehow, so that it works out of the box?

v2 rc3 of the extension was released recently and it doesn't use select from pg_config anymore so not sure if we should spend time on this
