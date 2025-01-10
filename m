From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] postgresql: fix build if pythonSupport is enabled
Date: Fri, 10 Jan 2025 19:01:39 +0000
Message-ID: <372655.c2583619645@nixpkgs.nixlore.dev>
In-Reply-To: <372655@nixpkgs.nixlore.dev>
References: <372655@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/372655#issuecomment-2583619645
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I added the following passthru test and confirmed the fix works:

```nix
            // lib.optionalAttrs pythonSupport {
              postgresql-python = stdenvNoCC.mkDerivation {
                name = "plpython-test-extension";
                dontUnpack = true;
                doCheck = true;
                nativeCheckInputs = [
                  postgresqlTestHook
                  (this.override { python3 = python3.withPackages (ps: [ ps.base58 ]); })
                ];
                failureHook = "postgresqlStop";
                postgresqlTestUserOptions = "LOGIN SUPERUSER";
                sql = ''
                  CREATE EXTENSION plpython3u;
                  DO LANGUAGE plpython3u $$
                    import base58
                  $$;
                '';
                passAsFile = [ "sql" ];
                checkPhase = ''
                  runHook preCheck
                  psql -a -v ON_ERROR_STOP=1 -f "$sqlPath"
                  runHook postCheck
                '';
                installPhase = "touch $out";
              };
```

But.. this needs to rebuild postgresql entirely, just for this test. And that's the case every time we change any of the provided python modules as well.

I wonder whether we can find a solution where we avoid the rebuilds?

Some ideas:
- plpython is just an extension actually - can we treat it as such and compile it independently from the main package?
- if so, can we provide additional packages as part of the environment we're creating with `postgresql.withPackages`, which we then need to call for plpython anyway?
