From: "lunik1" <lunik1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Package request: lakectl
Date: Fri, 16 Feb 2024 23:35:29 +0000
Message-ID: <289408@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/289408
X-GitHub-Login: lunik1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Project description**

The `lakectl` command line tool for use with [lakeFS](https://github.com/treeverse/lakeFS)

**Metadata**

* homepage URL: https://lakefs.io/
* source URL: https://github.com/treeverse/lakeFS
* license: apache
* platforms: linux, darwin

---

I took a crack at this with

```nix
{ lib
, buildGoModule
, fetchFromGitHub
}:

buildGoModule rec {
  pname = "lakectl";
  version = "1.11.0";

  src = fetchFromGitHub {
    owner = "treeverse";
    repo = "lakeFS";
    rev = "v${version}";
    hash = "sha256-ft1a2MbF9i4gZLnRBU+rPdllt0Y2OOPKDXJbsdBgb3c=";
  };

  ldflags = [ "-X github.com/treeverse/lakefs/pkg/version.Version=${version}" ];

  preBuild = ''
    go generate ./pkg/api/apigen ./pkg/auth
  '';

  subPackages = [ "cmd/lakectl" ];

  vendorHash = "sha256-DEPK7SQsZ/ebDZXLOVbseW3BWPbns3THljrGTHIQ96w=";

  meta = with lib; {
    description = "Git for data";
    homepage = "https://lakefs.io/";
    license = licenses.asl20;
    maintainers = with maintainers; [ lunik1 ];
  };
}
```

but this errors with

```
       last 10 log lines:
       > source root is source
       > patching sources
       > updateAutotoolsGnuConfigScriptsPhase
       > configuring
       > building
       > go: github.com/deepmap/oapi-codegen/cmd/oapi-codegen@v1.5.6: cannot query module due to -mod=vendor
       > pkg/api/apigen/doc.go:4: running "go": exit status 1
       > go: github.com/deepmap/oapi-codegen/cmd/oapi-codegen@v1.5.6: cannot query module due to -mod=vendor
       > pkg/auth/service.go:3: running "go": exit status 1
       > /nix/store/wr08yanv2bjrphhi5aai12hf2qz5kvic-stdenv-linux/setup: line 131: pop_var_context: head of shell_variables not a function context
```

Maybe somebody who knows more about go packaging knows what's up?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/289408
