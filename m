From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/16] zarf: 0.41.0 -> 0.50.0
Date: Sat, 22 Mar 2025 22:41:13 +0000
Message-ID: <388272.rc2008964162@nixpkgs.nixlore.dev>
In-Reply-To: <388272.patch.66a95275fc00@nixpkgs.nixlore.dev>
References: <388272@nixpkgs.nixlore.dev> <388272.patch.66a95275fc00@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/388272#discussion_r2008964162
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/za/zarf/package.nix b/pkgs/by-name/za/zarf/package.nix
> @@ -4,40 +4,69 @@
> [...]
>    '';
>  
> -  doCheck = false;
> +  nativeCheckInputs = [ git ];
> +
> +  checkPhase = ''
> +    go test -failfast $(go list ./... | grep -v '^github.com/zarf-dev/zarf/src/test' | grep -v '^github.com/zarf-dev/zarf/src/internal/packager/images' )
> +  '';

```suggestion
  checkPhase = ''
    runHook preCheck
    # zarf tests skipped because [reason].
    # images tests require running docker.
    go test -failfast $(go list ./... | grep -v '^github.com/zarf-dev/zarf/src/test' | grep -v '^github.com/zarf-dev/zarf/src/internal/packager/images' )
    runHook postCheck
  '';
```
Fill in for `[reason]`.

The build sandbox does not have internet access, so you need to add at least this to the exclusion list:
```
--- FAIL: TestLintPackageWithImports (0.00s)
    lint_test.go:159:
                Error Trace:    github.com/zarf-dev/zarf/src/pkg/lint/lint_test.go:159
                Error:          Should be in error chain:
                                expected: %!q(**lint.LintError=0xc000712ce8)
                                in chain: "published skeleton package for \"oci://ghcr.io/zarf-dev/packages/dos-games:1.1.0\" does not exist: Get \"https://ghcr.io/v2/zarf-dev/packages/dos-games/manifests/1.1.0\": dial tcp: lookup ghcr.io on [::1]:53: read udp [::1]:34328->[::1]:53: read: connection refused"
                                        "Get \"https://ghcr.io/v2/zarf-dev/packages/dos-games/manifests/1.1.0\": dial tcp: lookup ghcr.io on [::1]:53: read udp [::1]:34328->[::1]:53: read: connection refused"
                                        "dial tcp: lookup ghcr.io on [::1]:53: read udp [::1]:34328->[::1]:53: read: connection refused"
                                        "lookup ghcr.io on [::1]:53: read udp [::1]:34328->[::1]:53: read: connection refused"
                Test:           TestLintPackageWithImports
FAIL
FAIL    github.com/zarf-dev/zarf/src/pkg/lint   0.031s
```
