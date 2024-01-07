From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mockgen: change upstream to uber-go fork
Date: Sun, 07 Jan 2024 16:04:16 +0000
Message-ID: <277625.c1880099002@nixpkgs.nixlore.dev>
In-Reply-To: <277625@nixpkgs.nixlore.dev>
References: <277625@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/277625#issuecomment-1880099002
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This change broke the build of the evcc go modules. Reverse dependencies should have been built before merging :disappointed:

```
$ nix-build -A evcc.goModules --check
[...]
evcc-0.123.2-go-modules> go: downloading github.com/jmespath/go-jmespath v0.4.0
evcc-0.123.2-go-modules> prog.go:13:2: no required module provides package go.uber.org/mock/mockgen/model; to add it:
evcc-0.123.2-go-modules> 	go get go.uber.org/mock/mockgen/model
evcc-0.123.2-go-modules> prog.go:13:2: no required module provides package go.uber.org/mock/mockgen/model; to add it:
evcc-0.123.2-go-modules> 	go get go.uber.org/mock/mockgen/model
evcc-0.123.2-go-modules> prog.go:15:2: no required module provides package github.com/evcc-io/evcc/api: go.mod file not found in current directory or any parent directory; see 'go help mod'
evcc-0.123.2-go-modules> prog.go:13:2: no required module provides package go.uber.org/mock/mockgen/model: go.mod file not found in current directory or any parent directory; see 'go help '
evcc-0.123.2-go-modules> 2024/01/07 16:03:06 Loading input failed: exit status 1
evcc-0.123.2-go-modules> api/api.go:12: running "mockgen": exit status 1
evcc-0.123.2-go-modules> prog.go:13:2: no required module provides package go.uber.org/mock/mockgen/model; to add it:
evcc-0.123.2-go-modules> 	go get go.uber.org/mock/mockgen/model
evcc-0.123.2-go-modules> prog.go:13:2: no required module provides package go.uber.org/mock/mockgen/model; to add it:
evcc-0.123.2-go-modules> 	go get go.uber.org/mock/mockgen/model
evcc-0.123.2-go-modules> prog.go:15:2: no required module provides package github.com/evcc-io/evcc/core/loadpoint: go.mod file not found in current directory or any parent directory; see ''
evcc-0.123.2-go-modules> prog.go:13:2: no required module provides package go.uber.org/mock/mockgen/model: go.mod file not found in current directory or any parent directory; see 'go help '
evcc-0.123.2-go-modules> 2024/01/07 16:03:17 Loading input failed: exit status 1
evcc-0.123.2-go-modules> core/loadpoint/api.go:9: running "mockgen": exit status 1
evcc-0.123.2-go-modules> prog.go:13:2: no required module provides package go.uber.org/mock/mockgen/model; to add it:
evcc-0.123.2-go-modules> 	go get go.uber.org/mock/mockgen/model
evcc-0.123.2-go-modules> prog.go:13:2: no required module provides package go.uber.org/mock/mockgen/model; to add it:
evcc-0.123.2-go-modules> 	go get go.uber.org/mock/mockgen/model
evcc-0.123.2-go-modules> prog.go:15:2: no required module provides package github.com/evcc-io/evcc/core/vehicle: go.mod file not found in current directory or any parent directory; see 'go'
evcc-0.123.2-go-modules> prog.go:13:2: no required module provides package go.uber.org/mock/mockgen/model: go.mod file not found in current directory or any parent directory; see 'go help '
evcc-0.123.2-go-modules> 2024/01/07 16:03:17 Loading input failed: exit status 1
evcc-0.123.2-go-modules> core/vehicle/api.go:9: running "mockgen": exit status 1
```

Any ideas?
