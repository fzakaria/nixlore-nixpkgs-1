From: "anthr76" <anthr76@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: CoreDNS externalPlugins not working as expected (missing go.sum entry)
Date: Mon, 29 Apr 2024 12:51:04 +0000
Message-ID: <307750@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/307750
X-GitHub-Login: anthr76
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

Consider this coreDNS config:
```nix
  services.coredns = {
    enable = true;
    package = (pkgs.coredns.override {
      externalPlugins = [
        {
          name = "k8s_gateway";
          repo = "github.com/ori-edge/k8s_gateway";
          version = "3645f683ae8ccebf8eae21d675874d8f8f7b54fa";
        }
        {
          name = "blocklist";
          repo = "github.com/relekang/coredns-blocklist";
          version = "6351d9fa5b2015074521df1684185d9b6607ae97";
        }
        {
          name = "tailscale";
          repo = "github.com/damomurf/coredns-tailscale";
          version = "750df081a3cc63f325ecfde6c30a974dc0e4bf56";
        }
      ];
      vendorHash = "";
    }).overrideAttrs
      (old: {
        # Checks are failing with plugins
        doCheck = false;
      });
  };
```
This fails to build
```console
go: github.com/coredns/coredns/plugin/bind imports
        k8s.io/utils/strings/slices: missing go.sum entry for module providing package k8s.io/utils/strings/slices (imported by github.com/coredns/coredns/plugin/bind); to add:
        go get github.com/coredns/coredns/plugin/bind
go: github.com/coredns/coredns/plugin/kubernetes imports
        k8s.io/klog/v2: missing go.sum entry for module providing package k8s.io/klog/v2 (imported by github.com/coredns/coredns/plugin/kubernetes); to add:
        go get github.com/coredns/coredns/plugin/kubernetes
go: github.com/coredns/coredns/plugin/kubernetes imports
        k8s.io/client-go/rest imports
        k8s.io/utils/clock: missing go.sum entry for module providing package k8s.io/utils/clock (imported by k8s.io/client-go/rest); to add:
        go get k8s.io/client-go/rest@v0.29.3
go: github.com/coredns/coredns/plugin/kubernetes imports
        k8s.io/client-go/tools/cache imports
        k8s.io/utils/buffer: missing go.sum entry for module providing package k8s.io/utils/buffer (imported by k8s.io/client-go/tools/cache); to add:
        go get k8s.io/client-go/tools/cache@v0.29.3
go: github.com/coredns/coredns/plugin/kubernetes imports
        k8s.io/client-go/tools/cache imports
        k8s.io/utils/pointer: missing go.sum entry for module providing package k8s.io/utils/pointer (imported by k8s.io/client-go/tools/cache); to add:
        go get k8s.io/client-go/tools/cache@v0.29.3
go: github.com/coredns/coredns/plugin/kubernetes imports
        k8s.io/client-go/tools/cache imports
        k8s.io/utils/trace: missing go.sum entry for module providing package k8s.io/utils/trace (imported by k8s.io/client-go/tools/cache); to add:
        go get k8s.io/client-go/tools/cache@v0.29.3
go: github.com/coredns/coredns/plugin/clouddns imports
        google.golang.org/api/dns/v1 imports
        google.golang.org/api/transport/http imports
        go.opentelemetry.io/contrib/instrumentation/net/http/otelhttp: missing go.sum entry for module providing package go.opentelemetry.io/contrib/instrumentation/net/http/otelhttp (imported by google.golang.org/api/transport/http); to add:
        go get google.golang.org/api/transport/http@v0.159.0
go: github.com/coredns/coredns/plugin/etcd imports
        go.etcd.io/etcd/client/v3 imports
        go.uber.org/zap imports
        go.uber.org/multierr: missing go.sum entry for module providing package go.uber.org/multierr (imported by go.uber.org/zap); to add:
        go get go.uber.org/zap@v1.26.0
go: github.com/coredns/coredns/plugin/kubernetes imports
        k8s.io/apimachinery/pkg/labels imports
        k8s.io/apimachinery/pkg/util/validation imports
        k8s.io/utils/net: missing go.sum entry for module providing package k8s.io/utils/net (imported by k8s.io/apimachinery/pkg/util/validation); to add:
        go get k8s.io/apimachinery/pkg/util/validation@v0.29.3
go: github.com/coredns/coredns/plugin/kubernetes imports
        k8s.io/client-go/kubernetes imports
        k8s.io/client-go/discovery imports
        github.com/google/gnostic-models/openapiv2: missing go.sum entry for module providing package github.com/google/gnostic-models/openapiv2 (imported by k8s.io/client-go/discovery); to add:
        go get k8s.io/client-go/discovery@v0.29.3
go: github.com/coredns/coredns/plugin/kubernetes imports
        k8s.io/client-go/kubernetes imports
        k8s.io/client-go/util/flowcontrol imports
        k8s.io/utils/clock/testing: missing go.sum entry for module providing package k8s.io/utils/clock/testing (imported by k8s.io/client-go/util/flowcontrol); to add:
        go get k8s.io/client-go/util/flowcontrol@v0.29.3
go: github.com/coredns/coredns/plugin/kubernetes imports
        k8s.io/client-go/kubernetes imports
        k8s.io/client-go/util/flowcontrol imports
        k8s.io/utils/integer: missing go.sum entry for module providing package k8s.io/utils/integer (imported by k8s.io/client-go/util/flowcontrol); to add:
        go get k8s.io/client-go/util/flowcontrol@v0.29.3
go: github.com/coredns/coredns/plugin/kubernetes imports
        k8s.io/client-go/kubernetes imports
        k8s.io/client-go/discovery imports
        k8s.io/client-go/openapi imports
        k8s.io/kube-openapi/pkg/handler3: missing go.sum entry for module providing package k8s.io/kube-openapi/pkg/handler3 (imported by k8s.io/client-go/openapi); to add:
        go get k8s.io/client-go/openapi@v0.29.3
go: github.com/coredns/coredns/plugin/kubernetes imports
        k8s.io/client-go/kubernetes imports
        k8s.io/client-go/discovery imports
        k8s.io/client-go/openapi imports
        k8s.io/kube-openapi/pkg/spec3: missing go.sum entry for module providing package k8s.io/kube-openapi/pkg/spec3 (imported by k8s.io/client-go/openapi); to add:
        go get k8s.io/client-go/openapi@v0.29.3
go: github.com/coredns/coredns/plugin/kubernetes imports
        k8s.io/client-go/kubernetes imports
        k8s.io/client-go/discovery imports
        k8s.io/client-go/openapi imports
        k8s.io/kube-openapi/pkg/validation/spec: missing go.sum entry for module providing package k8s.io/kube-openapi/pkg/validation/spec (imported by k8s.io/client-go/openapi); to add:
        go get k8s.io/client-go/openapi@v0.29.3
go: github.com/coredns/coredns/plugin/kubernetes imports
        k8s.io/client-go/kubernetes imports
        k8s.io/client-go/discovery imports
        k8s.io/client-go/openapi imports
        k8s.io/apimachinery/pkg/util/managedfields imports
        k8s.io/kube-openapi/pkg/schemaconv: missing go.sum entry for module providing package k8s.io/kube-openapi/pkg/schemaconv (imported by k8s.io/apimachinery/pkg/util/managedfields); to add:
        go get k8s.io/apimachinery/pkg/util/managedfields@v0.29.3
go: github.com/coredns/coredns/plugin/kubernetes imports
        k8s.io/client-go/kubernetes imports
        k8s.io/client-go/discovery imports
        k8s.io/client-go/openapi imports
        k8s.io/apimachinery/pkg/util/managedfields imports
        k8s.io/kube-openapi/pkg/util/proto: missing go.sum entry for module providing package k8s.io/kube-openapi/pkg/util/proto (imported by k8s.io/apimachinery/pkg/util/managedfields); to add:
        go get k8s.io/apimachinery/pkg/util/managedfields@v0.29.3
```
### Steps To Reproduce
Steps to reproduce the behavior:
1. Use the provided snippet on nixos-unstable
2. Observe build failure

### Expected behavior

I expect the build to tell me my hash is mis-matched (successful build)

### Screenshots
https://gist.github.com/anthr76/5d5f43ecc2791c1d1859a6d0dcaf0b67

### Additional context
It seems like the issue lies within `modBuildPhase` but it's hard to tell.

### Notify maintainers

@bct
@de11n
@KFearsoff
@bjornfor
@rtreffer
@DeltaEvo
@rushmorem

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
 - system: `"x86_64-linux"`
 - host os: `Linux 6.8.7-cachyos, NixOS, 24.05 (Uakari), 24.05.20240416.66adc1e`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.2`
 - nixpkgs: `/nix/store/6bf943g0mlhymyffs9dflzgc78r93s60-source`
```
---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/307750
