From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] prometheus: 3.0.1 -> 3.1.0; document prometheus upgrade
Date: Wed, 05 Feb 2025 18:47:46 +0000
Message-ID: <379084.c2637746682@nixpkgs.nixlore.dev>
In-Reply-To: <379084@nixpkgs.nixlore.dev>
References: <379084@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/379084#issuecomment-2637746682
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The go security scanner in GitHub is complete mud and has a false positive rate of way over 50%.

govulncheck actually analyses the code and if the application is even using that code path at all.

Running govulncheck ./... on the 3.0.1 tag locally reveals two CVEs which are fixed by updating the go compiler, not prometheus.

```
 ➜ govulncheck ./...
=== Symbol Results ===

Vulnerability #1: GO-2025-3420
    Sensitive headers incorrectly sent after cross-domain redirect in net/http
  More info: https://pkg.go.dev/vuln/GO-2025-3420
  Standard library
    Found in: net/http@go1.23.4
    Fixed in: net/http@go1.23.5
    Example traces found:
      #1: storage/remote/client.go:379:30: remote.Client.Read calls http.Client.Do
      #2: storage/remote/client.go:247:33: remote.injectHeadersRoundTripper.RoundTrip calls oauth2.Transport.RoundTrip, which eventually calls http.Client.PostForm
      #3: cmd/promtool/debug.go:38:24: promtool.debugWrite calls http.Get

Vulnerability #2: GO-2025-3373
    Usage of IPv6 zone IDs can bypass URI name constraints in crypto/x509
  More info: https://pkg.go.dev/vuln/GO-2025-3373
  Standard library
    Found in: crypto/x509@go1.23.4
    Fixed in: crypto/x509@go1.23.5
    Example traces found:
      #1: cmd/prometheus/main.go:1003:28: prometheus.main calls web.Validate, which eventually calls x509.CertPool.AppendCertsFromPEM
      #2: tsdb/wlog/wlog.go:1039:21: wlog.segmentBufReader.Read calls bufio.Reader.Read, which eventually calls x509.Certificate.Verify
      #3: tsdb/wlog/wlog.go:1039:21: wlog.segmentBufReader.Read calls bufio.Reader.Read, which eventually calls x509.Certificate.VerifyHostname
      #4: promql/value.go:391:21: promql.Result.String calls x509.HostnameError.Error
      #5: storage/remote/azuread/azuread.go:287:45: azuread.newSDKTokenCredential calls azidentity.NewDefaultAzureCredential, which eventually calls x509.MarshalECPrivateKey
      #6: storage/remote/azuread/azuread.go:287:45: azuread.newSDKTokenCredential calls azidentity.NewDefaultAzureCredential, which eventually calls x509.MarshalPKCS1PrivateKey
      #7: discovery/nomad/nomad.go:152:32: nomad.NewDiscovery calls api.NewClient, which eventually calls x509.ParseCertificate
      #8: discovery/nomad/nomad.go:152:32: nomad.NewDiscovery calls api.NewClient, which eventually calls x509.ParseECPrivateKey
      #9: discovery/nomad/nomad.go:152:32: nomad.NewDiscovery calls api.NewClient, which eventually calls x509.ParsePKCS1PrivateKey
      #10: discovery/nomad/nomad.go:152:32: nomad.NewDiscovery calls api.NewClient, which eventually calls x509.ParsePKCS8PrivateKey
      #11: notifier/notifier.go:704:15: notifier.Manager.Stop calls sync.Once.Do, which eventually calls x509.ParsePKIXPublicKey

Your code is affected by 2 vulnerabilities from the Go standard library.
This scan also found 0 vulnerabilities in packages you import and 4
vulnerabilities in modules you require, but your code doesn't appear to call
these vulnerabilities.
Use '-show verbose' for more details.
```


when run with verbose we see that https://pkg.go.dev/vuln/GO-2024-3321 aka [CVE-2024-45337](https://github.com/advisories/GHSA-v778-237x-gjrc) aka GHSA-v778-237x-gjrc is not affected.


```
 ➜ govulncheck -show verbose ./...
Fetching vulnerabilities from the database...

Checking the code against the vulnerabilities...

The package pattern matched the following 101 root packages:
  github.com/prometheus/prometheus/discovery/targetgroup
  github.com/prometheus/prometheus/discovery
  github.com/prometheus/prometheus/model/labels
  github.com/prometheus/prometheus/model/relabel
  github.com/prometheus/prometheus/storage/remote/azuread
  github.com/prometheus/prometheus/storage/remote/googleiam
  github.com/prometheus/prometheus/config
  github.com/prometheus/prometheus/model/exemplar
  github.com/prometheus/prometheus/model/histogram
  github.com/prometheus/prometheus/model/metadata
  github.com/prometheus/prometheus/notifier
  github.com/prometheus/prometheus/discovery/refresh
  github.com/prometheus/prometheus/util/strutil
  github.com/prometheus/prometheus/discovery/aws
  github.com/prometheus/prometheus/discovery/azure
  github.com/prometheus/prometheus/discovery/consul
  github.com/prometheus/prometheus/discovery/digitalocean
  github.com/prometheus/prometheus/discovery/dns
  github.com/prometheus/prometheus/discovery/eureka
  github.com/prometheus/prometheus/discovery/file
  github.com/prometheus/prometheus/discovery/gce
  github.com/prometheus/prometheus/discovery/hetzner
  github.com/prometheus/prometheus/discovery/http
  github.com/prometheus/prometheus/discovery/ionos
  github.com/prometheus/prometheus/discovery/kubernetes
  github.com/prometheus/prometheus/discovery/linode
  github.com/prometheus/prometheus/discovery/marathon
  github.com/prometheus/prometheus/discovery/moby
  github.com/prometheus/prometheus/discovery/nomad
  github.com/prometheus/prometheus/discovery/openstack
  github.com/prometheus/prometheus/discovery/ovhcloud
  github.com/prometheus/prometheus/discovery/puppetdb
  github.com/prometheus/prometheus/discovery/scaleway
  github.com/prometheus/prometheus/discovery/triton
  github.com/prometheus/prometheus/discovery/uyuni
  github.com/prometheus/prometheus/discovery/vultr
  github.com/prometheus/prometheus/util/osutil
  github.com/prometheus/prometheus/discovery/xds
  github.com/prometheus/prometheus/util/treecache
  github.com/prometheus/prometheus/discovery/zookeeper
  github.com/prometheus/prometheus/plugins
  github.com/prometheus/prometheus/model/timestamp
  github.com/prometheus/prometheus/model/value
  github.com/prometheus/prometheus/promql/parser/posrange
  github.com/prometheus/prometheus/tsdb/chunkenc
  github.com/prometheus/prometheus/tsdb/errors
  github.com/prometheus/prometheus/tsdb/fileutil
  github.com/prometheus/prometheus/tsdb/chunks
  github.com/prometheus/prometheus/util/annotations
  github.com/prometheus/prometheus/storage
  github.com/prometheus/prometheus/promql/parser
  github.com/prometheus/prometheus/util/almost
  github.com/prometheus/prometheus/util/stats
  github.com/prometheus/prometheus/util/zeropool
  github.com/prometheus/prometheus/promql
  github.com/prometheus/prometheus/template
  github.com/prometheus/prometheus/model/rulefmt
  github.com/prometheus/prometheus/rules
  github.com/prometheus/prometheus/prompb/io/prometheus/client
  github.com/prometheus/prometheus/util/convertnhcb
  github.com/prometheus/prometheus/model/textparse
  github.com/prometheus/prometheus/util/logging
  github.com/prometheus/prometheus/util/pool
  github.com/prometheus/prometheus/scrape
  github.com/prometheus/prometheus/prompb
  github.com/prometheus/prometheus/prompb/io/prometheus/write/v2
  github.com/prometheus/prometheus/storage/remote/otlptranslator/prometheus
  github.com/prometheus/prometheus/storage/remote/otlptranslator/prometheusremotewrite
  github.com/prometheus/prometheus/tsdb/encoding
  github.com/prometheus/prometheus/tsdb/tombstones
  github.com/prometheus/prometheus/tsdb/record
  github.com/prometheus/prometheus/tsdb/wlog
  github.com/prometheus/prometheus/util/gate
  github.com/prometheus/prometheus/storage/remote
  github.com/prometheus/prometheus/tracing
  github.com/prometheus/prometheus/tsdb/goversion
  github.com/prometheus/prometheus/tsdb/index
  github.com/prometheus/prometheus/util/testutil
  github.com/prometheus/prometheus/tsdb/tsdbutil
  github.com/prometheus/prometheus/tsdb
  github.com/prometheus/prometheus/tsdb/agent
  github.com/prometheus/prometheus/util/documentcli
  github.com/prometheus/prometheus/util/notifications
  github.com/prometheus/prometheus/util/runtime
  github.com/prometheus/prometheus/util/httputil
  github.com/prometheus/prometheus/util/netconnlimit
  github.com/prometheus/prometheus/util/jsonutil
  github.com/prometheus/prometheus/web/api/v1
  github.com/prometheus/prometheus/web/ui
  github.com/prometheus/prometheus/web
  github.com/prometheus/prometheus/cmd/prometheus
  github.com/prometheus/prometheus/util/teststorage
  github.com/prometheus/prometheus/promql/promqltest
  github.com/prometheus/prometheus/util/fmtutil
  github.com/prometheus/prometheus/util/junitxml
  github.com/prometheus/prometheus/cmd/promtool
  github.com/prometheus/prometheus/discovery/install
  github.com/prometheus/prometheus/documentation/examples/custom-sd/adapter
  github.com/prometheus/prometheus/documentation/examples/custom-sd/adapter-usage
  github.com/prometheus/prometheus/prompb/rwcommon
  github.com/prometheus/prometheus/util/runutil
Govulncheck scanned the following 181 modules and the go1.23.4 standard library:
  github.com/prometheus/prometheus
  cloud.google.com/go/auth@v0.9.5
  cloud.google.com/go/auth/oauth2adapt@v0.2.4
  cloud.google.com/go/compute/metadata@v0.5.2
  github.com/Azure/azure-sdk-for-go/sdk/azcore@v1.14.0
  github.com/Azure/azure-sdk-for-go/sdk/azidentity@v1.7.0
  github.com/Azure/azure-sdk-for-go/sdk/internal@v1.10.0
  github.com/Azure/azure-sdk-for-go/sdk/resourcemanager/compute/armcompute/v5@v5.7.0
  github.com/Azure/azure-sdk-for-go/sdk/resourcemanager/network/armnetwork/v4@v4.3.0
  github.com/AzureAD/microsoft-authentication-library-for-go@v1.2.2
  github.com/Code-Hex/go-generics-cache@v1.5.1
  github.com/KimMachineGun/automemlimit@v0.6.1
  github.com/alecthomas/kingpin/v2@v2.4.0
  github.com/alecthomas/units@v0.0.0-20240626203959-61d1e3462e30
  github.com/armon/go-metrics@v0.4.1
  github.com/asaskevich/govalidator@v0.0.0-20230301143203-a9d515a09cc2
  github.com/aws/aws-sdk-go@v1.55.5
  github.com/bboreham/go-loser@v0.0.0-20230920113527-fcc2c21820a3
  github.com/beorn7/perks@v1.0.1
  github.com/cenkalti/backoff/v4@v4.3.0
  github.com/cespare/xxhash/v2@v2.3.0
  github.com/cilium/ebpf@v0.11.0
  github.com/cncf/xds/go@v0.0.0-20240723142845-024c85f92f20
  github.com/containerd/cgroups/v3@v3.0.3
  github.com/coreos/go-systemd/v22@v22.5.0
  github.com/davecgh/go-spew@v1.1.2-0.20180830191138-d8f796af33cc
  github.com/dennwc/varint@v1.0.0
  github.com/digitalocean/godo@v1.126.0
  github.com/distribution/reference@v0.5.0
  github.com/docker/docker@v27.3.1+incompatible
  github.com/docker/go-connections@v0.4.0
  github.com/docker/go-units@v0.5.0
  github.com/edsrzf/mmap-go@v1.1.0
  github.com/emicklei/go-restful/v3@v3.11.0
  github.com/envoyproxy/go-control-plane@v0.13.0
  github.com/envoyproxy/protoc-gen-validate@v1.1.0
  github.com/facette/natsort@v0.0.0-20181210072756-2cd4dd1e2dcb
  github.com/fatih/color@v1.16.0
  github.com/felixge/httpsnoop@v1.0.4
  github.com/fsnotify/fsnotify@v1.7.0
  github.com/fxamacker/cbor/v2@v2.7.0
  github.com/go-logr/logr@v1.4.2
  github.com/go-logr/stdr@v1.2.2
  github.com/go-openapi/analysis@v0.22.2
  github.com/go-openapi/errors@v0.22.0
  github.com/go-openapi/jsonpointer@v0.20.2
  github.com/go-openapi/jsonreference@v0.20.4
  github.com/go-openapi/loads@v0.21.5
  github.com/go-openapi/spec@v0.20.14
  github.com/go-openapi/strfmt@v0.23.0
  github.com/go-openapi/swag@v0.22.9
  github.com/go-openapi/validate@v0.23.0
  github.com/go-resty/resty/v2@v2.13.1
  github.com/go-zookeeper/zk@v1.0.4
  github.com/godbus/dbus/v5@v5.0.4
  github.com/gogo/protobuf@v1.3.2
  github.com/golang-jwt/jwt/v5@v5.2.1
  github.com/golang/groupcache@v0.0.0-20210331224755-41bb18bfe9da
  github.com/golang/protobuf@v1.5.4
  github.com/golang/snappy@v0.0.4
  github.com/google/gnostic-models@v0.6.8
  github.com/google/go-cmp@v0.6.0
  github.com/google/go-querystring@v1.1.0
  github.com/google/gofuzz@v1.2.0
  github.com/google/pprof@v0.0.0-20240711041743-f6c9dda6c6da
  github.com/google/s2a-go@v0.1.8
  github.com/google/uuid@v1.6.0
  github.com/googleapis/enterprise-certificate-proxy@v0.3.4
  github.com/googleapis/gax-go/v2@v2.13.0
  github.com/gophercloud/gophercloud@v1.14.1
  github.com/gorilla/websocket@v1.5.0
  github.com/grafana/regexp@v0.0.0-20240518133315-a468a5bfb3bc
  github.com/grpc-ecosystem/grpc-gateway/v2@v2.22.0
  github.com/hashicorp/consul/api@v1.29.4
  github.com/hashicorp/cronexpr@v1.1.2
  github.com/hashicorp/errwrap@v1.1.0
  github.com/hashicorp/go-cleanhttp@v0.5.2
  github.com/hashicorp/go-hclog@v1.6.3
  github.com/hashicorp/go-immutable-radix@v1.3.1
  github.com/hashicorp/go-multierror@v1.1.1
  github.com/hashicorp/go-retryablehttp@v0.7.7
  github.com/hashicorp/go-rootcerts@v1.0.2
  github.com/hashicorp/golang-lru@v0.6.0
  github.com/hashicorp/nomad/api@v0.0.0-20240717122358-3d93bd3778f3
  github.com/hashicorp/serf@v0.10.1
  github.com/hetznercloud/hcloud-go/v2@v2.13.1
  github.com/imdario/mergo@v0.3.16
  github.com/ionos-cloud/sdk-go/v6@v6.2.1
  github.com/jmespath/go-jmespath@v0.4.0
  github.com/josharian/intern@v1.0.0
  github.com/jpillora/backoff@v1.0.0
  github.com/json-iterator/go@v1.1.12
  github.com/julienschmidt/httprouter@v1.3.0
  github.com/klauspost/compress@v1.17.10
  github.com/kolo/xmlrpc@v0.0.0-20220921171641-a4b6fa1dd06b
  github.com/kylelemons/godebug@v1.1.0
  github.com/linode/linodego@v1.41.0
  github.com/mailru/easyjson@v0.7.7
  github.com/mattn/go-colorable@v0.1.13
  github.com/mattn/go-isatty@v0.0.20
  github.com/mdlayher/socket@v0.4.1
  github.com/mdlayher/vsock@v1.2.1
  github.com/miekg/dns@v1.1.62
  github.com/mitchellh/mapstructure@v1.5.0
  github.com/moby/docker-image-spec@v1.3.1
  github.com/modern-go/concurrent@v0.0.0-20180306012644-bacd9c7ef1dd
  github.com/modern-go/reflect2@v1.0.2
  github.com/munnerz/goautoneg@v0.0.0-20191010083416-a7dc8b61c822
  github.com/mwitkow/go-conntrack@v0.0.0-20190716064945-2f068394615f
  github.com/nsf/jsondiff@v0.0.0-20230430225905-43f6cf3098c1
  github.com/oklog/run@v1.1.0
  github.com/oklog/ulid@v1.3.1
  github.com/opencontainers/go-digest@v1.0.0
  github.com/opencontainers/image-spec@v1.0.2
  github.com/opencontainers/runtime-spec@v1.0.2
  github.com/ovh/go-ovh@v1.6.0
  github.com/pbnjay/memory@v0.0.0-20210728143218-7b4eea64cf58
  github.com/pkg/browser@v0.0.0-20240102092130-5ac0b6a4141c
  github.com/pkg/errors@v0.9.1
  github.com/pmezard/go-difflib@v1.0.1-0.20181226105442-5d4384ee4fb2
  github.com/prometheus/alertmanager@v0.27.0
  github.com/prometheus/client_golang@v1.20.5
  github.com/prometheus/client_model@v0.6.1
  github.com/prometheus/common@v0.60.1
  github.com/prometheus/common/sigv4@v0.1.0
  github.com/prometheus/exporter-toolkit@v0.13.0
  github.com/prometheus/procfs@v0.15.1
  github.com/scaleway/scaleway-sdk-go@v1.0.0-beta.30
  github.com/shurcooL/httpfs@v0.0.0-20230704072500-f1e31cf0ba5c
  github.com/sirupsen/logrus@v1.9.3
  github.com/spf13/pflag@v1.0.5
  github.com/stretchr/testify@v1.9.0
  github.com/vultr/govultr/v2@v2.17.2
  github.com/x448/float16@v0.8.4
  github.com/xhit/go-str2duration/v2@v2.1.0
  go.mongodb.org/mongo-driver@v1.14.0
  go.opencensus.io@v0.24.0
  go.opentelemetry.io/collector/pdata@v1.16.0
  go.opentelemetry.io/collector/semconv@v0.110.0
  go.opentelemetry.io/contrib/instrumentation/net/http/httptrace/otelhttptrace@v0.56.0
  go.opentelemetry.io/contrib/instrumentation/net/http/otelhttp@v0.56.0
  go.opentelemetry.io/otel@v1.31.0
  go.opentelemetry.io/otel/exporters/otlp/otlptrace@v1.30.0
  go.opentelemetry.io/otel/exporters/otlp/otlptrace/otlptracegrpc@v1.30.0
  go.opentelemetry.io/otel/exporters/otlp/otlptrace/otlptracehttp@v1.30.0
  go.opentelemetry.io/otel/metric@v1.31.0
  go.opentelemetry.io/otel/sdk@v1.30.0
  go.opentelemetry.io/otel/trace@v1.31.0
  go.opentelemetry.io/proto/otlp@v1.3.1
  go.uber.org/atomic@v1.11.0
  go.uber.org/automaxprocs@v1.6.0
  go.uber.org/goleak@v1.3.0
  go.uber.org/multierr@v1.11.0
  golang.org/x/crypto@v0.28.0
  golang.org/x/exp@v0.0.0-20240119083558-1b970713d09a
  golang.org/x/net@v0.30.0
  golang.org/x/oauth2@v0.23.0
  golang.org/x/sync@v0.8.0
  golang.org/x/sys@v0.26.0
  golang.org/x/term@v0.25.0
  golang.org/x/text@v0.19.0
  golang.org/x/time@v0.6.0
  google.golang.org/api@v0.199.0
  google.golang.org/genproto/googleapis/api@v0.0.0-20240903143218-8af14fe29dc1
  google.golang.org/genproto/googleapis/rpc@v0.0.0-20240903143218-8af14fe29dc1
  google.golang.org/grpc@v1.67.1
  google.golang.org/protobuf@v1.34.2
  gopkg.in/inf.v0@v0.9.1
  gopkg.in/ini.v1@v1.67.0
  gopkg.in/yaml.v2@v2.4.0
  gopkg.in/yaml.v3@v3.0.1
  k8s.io/api@v0.31.1
  k8s.io/apimachinery@v0.31.1
  k8s.io/client-go@v0.31.1
  k8s.io/klog@v1.0.0
  k8s.io/klog/v2@v2.130.1
  k8s.io/kube-openapi@v0.0.0-20240228011516-70dd3763d340
  k8s.io/utils@v0.0.0-20240711033017-18e509b52bc8
  sigs.k8s.io/json@v0.0.0-20221116044647-bc3834ca7abd
  sigs.k8s.io/structured-merge-diff/v4@v4.4.1
  sigs.k8s.io/yaml@v1.4.0

=== Symbol Results ===

Vulnerability #1: GO-2025-3420
    Sensitive headers incorrectly sent after cross-domain redirect in net/http
  More info: https://pkg.go.dev/vuln/GO-2025-3420
  Standard library
    Found in: net/http@go1.23.4
    Fixed in: net/http@go1.23.5
    Example traces found:
      #1: storage/remote/client.go:379:30: remote.Client.Read calls http.Client.Do
      #2: storage/remote/client.go:247:33: remote.injectHeadersRoundTripper.RoundTrip calls oauth2.Transport.RoundTrip, which eventually calls http.Client.PostForm
      #3: cmd/promtool/debug.go:38:24: promtool.debugWrite calls http.Get

Vulnerability #2: GO-2025-3373
    Usage of IPv6 zone IDs can bypass URI name constraints in crypto/x509
  More info: https://pkg.go.dev/vuln/GO-2025-3373
  Standard library
    Found in: crypto/x509@go1.23.4
    Fixed in: crypto/x509@go1.23.5
    Example traces found:
      #1: cmd/prometheus/main.go:1003:28: prometheus.main calls web.Validate, which eventually calls x509.CertPool.AppendCertsFromPEM
      #2: tsdb/wlog/wlog.go:1039:21: wlog.segmentBufReader.Read calls bufio.Reader.Read, which eventually calls x509.Certificate.Verify
      #3: tsdb/wlog/wlog.go:1039:21: wlog.segmentBufReader.Read calls bufio.Reader.Read, which eventually calls x509.Certificate.VerifyHostname
      #4: promql/value.go:391:21: promql.Result.String calls x509.HostnameError.Error
      #5: storage/remote/azuread/azuread.go:287:45: azuread.newSDKTokenCredential calls azidentity.NewDefaultAzureCredential, which eventually calls x509.MarshalECPrivateKey
      #6: storage/remote/azuread/azuread.go:287:45: azuread.newSDKTokenCredential calls azidentity.NewDefaultAzureCredential, which eventually calls x509.MarshalPKCS1PrivateKey
      #7: discovery/nomad/nomad.go:152:32: nomad.NewDiscovery calls api.NewClient, which eventually calls x509.ParseCertificate
      #8: discovery/nomad/nomad.go:152:32: nomad.NewDiscovery calls api.NewClient, which eventually calls x509.ParseECPrivateKey
      #9: discovery/nomad/nomad.go:152:32: nomad.NewDiscovery calls api.NewClient, which eventually calls x509.ParsePKCS1PrivateKey
      #10: discovery/nomad/nomad.go:152:32: nomad.NewDiscovery calls api.NewClient, which eventually calls x509.ParsePKCS8PrivateKey
      #11: notifier/notifier.go:704:15: notifier.Manager.Stop calls sync.Once.Do, which eventually calls x509.ParsePKIXPublicKey

=== Package Results ===

No other vulnerabilities found.

=== Module Results ===

Vulnerability #1: GO-2024-3333
    Non-linear parsing of case-insensitive content in golang.org/x/net/html
  More info: https://pkg.go.dev/vuln/GO-2024-3333
  Module: golang.org/x/net
    Found in: golang.org/x/net@v0.30.0
    Fixed in: golang.org/x/net@v0.33.0

Vulnerability #2: GO-2024-3321
    Misuse of ServerConfig.PublicKeyCallback may cause authorization bypass in
    golang.org/x/crypto
  More info: https://pkg.go.dev/vuln/GO-2024-3321
  Module: golang.org/x/crypto
    Found in: golang.org/x/crypto@v0.28.0
    Fixed in: golang.org/x/crypto@v0.31.0

Vulnerability #3: GO-2022-0646
    CBC padding oracle issue in AWS S3 Crypto SDK for golang in
    github.com/aws/aws-sdk-go
  More info: https://pkg.go.dev/vuln/GO-2022-0646
  Module: github.com/aws/aws-sdk-go
    Found in: github.com/aws/aws-sdk-go@v1.55.5
    Fixed in: N/A

Vulnerability #4: GO-2022-0635
    In-band key negotiation issue in AWS S3 Crypto SDK for golang in
    github.com/aws/aws-sdk-go
  More info: https://pkg.go.dev/vuln/GO-2022-0635
  Module: github.com/aws/aws-sdk-go
    Found in: github.com/aws/aws-sdk-go@v1.55.5
    Fixed in: N/A

Your code is affected by 2 vulnerabilities from the Go standard library.
This scan also found 0 vulnerabilities in packages you import and 4
vulnerabilities in modules you require, but your code doesn't appear to call
these vulnerabilities.
```
