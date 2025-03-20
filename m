From: "corpix" <corpix@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: go: tls handshake timeout in 1.24.1
Date: Thu, 20 Mar 2025 19:01:29 +0000
Message-ID: <391635@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/391635
X-GitHub-Login: corpix
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.05)

### Describe the bug

Got tls handshake timeouts with latest go version (1.24.1), while 1.23.7 works fine.

### Steps to reproduce

1.24.1:
```
 ~ # rm -rf /tmp/athens073634548; mkdir -p /tmp/athens073634548 ; GOPATH=/tmp/athens073634548 GOCACHE=/tmp/athens073634548/cache GO111MODULE=on GODEBUG=netdns=cgo,httptrace=1,tlshandshake=1,http2client=1 GOFLAGS=-v GOPROXY=https://proxy.golang.org,direct /nix/store/cfjhl0kn7xc65466pha9fkrvigw3g72n-go-1.24.1/bin/go mod download -json golang.org/x/tools@v0.25.0
{
	"Path": "golang.org/x/tools",
	"Version": "v0.25.0",
	"Error": "golang.org/x/tools@v0.25.0: Get \"https://proxy.golang.org/golang.org/x/tools/@v/v0.25.0.info\": net/http: TLS handshake timeout"
}
```

1.23.7:
```
 ~ # rm -rf /tmp/athens073634548; mkdir -p /tmp/athens073634548 ; GOPATH=/tmp/athens073634548 GOCACHE=/tmp/athens073634548/cache GO111MODULE=on GODEBUG=netdns=cgo,httptrace=1,tlshandshake=1,http2client=1 GOFLAGS=-v GOPROXY=https://proxy.golang.org,direct /nix/store/valwknmr0qzxq70h4ijm9w1jvgc3grsp-go-1.23.7/bin/go mod download -json golang.org/x/tools@v0.25.0
{
	"Path": "golang.org/x/tools",
	"Version": "v0.25.0",
	"Info": "/tmp/athens073634548/pkg/mod/cache/download/golang.org/x/tools/@v/v0.25.0.info",
	"GoMod": "/tmp/athens073634548/pkg/mod/cache/download/golang.org/x/tools/@v/v0.25.0.mod",
	"Zip": "/tmp/athens073634548/pkg/mod/cache/download/golang.org/x/tools/@v/v0.25.0.zip",
	"Dir": "/tmp/athens073634548/pkg/mod/golang.org/x/tools@v0.25.0",
	"Sum": "h1:oFU9pkj/iJgs+0DT+VMHrx+oBKs/LJMV+Uvg78sl+fE=",
	"GoModSum": "h1:/vtpO8WL1N9cQC3FN5zPqb//fRXskFHbLKk4OW1Q7rg=",
	"Origin": {
		"VCS": "git",
		"URL": "https://go.googlesource.com/tools",
		"Hash": "7398f36f576504906456476c2f6251b76feb664e",
		"Ref": "refs/tags/v0.25.0"
	}
}
```

### Expected behaviour

No tls handhake timeouts, I expecting `go mod download` to finish successfully just like it does in 1.23.7

### Screenshots

_No response_

### Relevant log output

```console

```

### Additional context

_No response_

### System metadata

root@alexandria ~# nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.6.71, NixOS, 25.05 (Warbler), 25.05pre-git`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.24.12`
 - nixpkgs: `/nix/store/wsvzs7f84jryvwrkdsq8ww0vqd4mf12d-nixpkgs`

### Notify maintainers




### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aopen+is%3Aissue+label%3A%220.kind%3A+bug%22+-label%3A%226.topic%3A+darwin%22+-label%3A%226.topic%3A+nixos%22). 
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/391635
