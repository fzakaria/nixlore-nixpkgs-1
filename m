From: "terrorbyte" <terrorbyte@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] foks: init at 0.1.7
Date: Fri, 11 Jul 2025 19:48:53 +0000
Message-ID: <424406.c3063595609@nixpkgs.nixlore.dev>
In-Reply-To: <424406@nixpkgs.nixlore.dev>
References: <424406@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/424406#issuecomment-3063595609
X-GitHub-Login: terrorbyte
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm pretty unhappy with the `postPatch` removal of a few of the components, but the go module builds fail on the project not having certain packages in their `go.mod` directly. This emits a build error:
```
go: github.com/foks-proj/go-foks/server/web/app imports
        github.com/foks-proj/go-foks/server/web/app/admin: no required module provides package github.com/foks-proj/go-foks/server/web/app/admin; to add it:
        go get github.com/foks-proj/go-foks/server/web/app/admin
go: github.com/foks-proj/go-foks/server/web/app imports
        github.com/foks-proj/go-foks/server/web/app/oauth2: no required module provides package github.com/foks-proj/go-foks/server/web/app/oauth2; to add it:
        go get github.com/foks-proj/go-foks/server/web/app/oauth2
go: github.com/foks-proj/go-foks/integration-tests/cli tested by
        github.com/foks-proj/go-foks/integration-tests/cli.test imports
        github.com/foks-proj/go-foks/integration-tests/common: no required module provides package github.com/foks-proj/go-foks/integration-tests/common; to add it:
        go get github.com/foks-proj/go-foks/integration-tests/common
```

I attempted to hack around this by excluding the packages from build, but that didn't fix the build. If I missed something obvious for that please let me know.
