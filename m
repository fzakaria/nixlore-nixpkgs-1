From: "n8henrie" <n8henrie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: tailscale
Date: Wed, 05 Mar 2025 17:34:17 +0000
Message-ID: <387340.c2701624606@nixpkgs.nixlore.dev>
In-Reply-To: <387340@nixpkgs.nixlore.dev>
References: <387340@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/387340#issuecomment-2701624606
X-GitHub-Login: n8henrie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Still fails with `__darwinAllowLocalNetworking = true;`, but the failure is different:

```
this derivation will be built:
  /nix/store/f4bk0fd68ghvdnhd2q8m9mqcb51k0jyr-tailscale-1.80.3.drv
building '/nix/store/f4bk0fd68ghvdnhd2q8m9mqcb51k0jyr-tailscale-1.80.3.drv'...
tailscale> Running phase: unpackPhase
tailscale> unpacking source archive /nix/store/v9zk9mm61y9n5hg0j575v7dj6bjd0w3p-source
tailscale> source root is source
tailscale> Running phase: patchPhase
tailscale> applying patch /nix/store/9yqyzxlf7mqjr29bwyldxk0xpi2hdgk1-325ca13c4549c1af58273330744d160602218af9.patch
tailscale> patching file cmd/tailscale/cli/ssh.go
tailscale> Running phase: updateAutotoolsGnuConfigScriptsPhase
tailscale> Running phase: configurePhase
tailscale> Running phase: buildPhase
tailscale> Building subPackage ./cmd/derper
tailscale> Building subPackage ./cmd/derpprobe
tailscale> Building subPackage ./cmd/tailscaled
tailscale> Building subPackage ./cmd/tsidp
tailscale> Running phase: checkPhase
tailscale> ok   tailscale.com   0.193s
tailscale> ok   tailscale.com/appc      0.160s
tailscale> ?    tailscale.com/appc/appctest     [no test files]
tailscale> ok   tailscale.com/atomicfile        0.149s
tailscale> ok   tailscale.com/chirp     0.641s
tailscale> ok   tailscale.com/client/tailscale  0.301s
tailscale> ok   tailscale.com/client/web        0.228s
tailscale> ok   tailscale.com/clientupdate      0.183s
tailscale> ok   tailscale.com/clientupdate/distsign     0.197s
tailscale> ok   tailscale.com/cmd/cloner        0.146s
tailscale> package tailscale.com/cmd/containerboot: build constraints exclude all Go files in /private/tmp/nix-build-tailscale-1.80.3.drv-0/source/cmd/containerboot
tailscale> ok   tailscale.com/cmd/derper        0.512s
tailscale> ok   tailscale.com/cmd/gitops-pusher 0.154s
tailscale> ok   tailscale.com/cmd/k8s-nameserver        0.316s
tailscale> ok   tailscale.com/cmd/k8s-operator  0.557s
tailscale> ok   tailscale.com/cmd/k8s-operator/e2e      0.460s
tailscale> ok   tailscale.com/cmd/k8s-operator/generate 0.142s [no tests to run]
tailscale> ok   tailscale.com/cmd/sniproxy      1.887s
tailscale> ?    tailscale.com/cmd/speedtest     [no test files]
tailscale> ok   tailscale.com/cmd/tailscale     0.350s
tailscale> ok   tailscale.com/cmd/tailscale/cli 0.626s
tailscale> ok   tailscale.com/cmd/tailscale/cli/ffcomplete/internal     0.153s
tailscale> ok   tailscale.com/cmd/tailscaled    1.181s
tailscale> ok   tailscale.com/cmd/testwrapper   1.776s
tailscale> ok   tailscale.com/cmd/testwrapper/flakytest 0.122s
tailscale> ok   tailscale.com/cmd/viewer        0.163s
tailscale> ok   tailscale.com/control/controlbase       0.274s
tailscale> ok   tailscale.com/control/controlclient     0.224s
tailscale> ok   tailscale.com/control/controlhttp       0.317s
tailscale> ok   tailscale.com/control/controlknobs      0.142s
tailscale> ok   tailscale.com/derp      0.571s
tailscale> ok   tailscale.com/derp/derphttp     0.937s
tailscale> ?    tailscale.com/derp/xdp  [no test files]
tailscale> ok   tailscale.com/disco     0.149s
tailscale> ok   tailscale.com/doctor    0.172s
tailscale> ok   tailscale.com/doctor/permissions        0.142s
tailscale> ok   tailscale.com/drive     0.154s
tailscale> ok   tailscale.com/drive/driveimpl   7.293s
tailscale> ok   tailscale.com/drive/driveimpl/compositedav      0.713s
tailscale> ok   tailscale.com/drive/driveimpl/dirfs     0.205s
tailscale> ok   tailscale.com/drive/driveimpl/shared    0.158s
tailscale> ?    tailscale.com/envknob   [no test files]
tailscale> ok   tailscale.com/envknob/logknob   0.147s
tailscale> ok   tailscale.com/health    1.192s
tailscale> ok   tailscale.com/hostinfo  0.159s
tailscale> ok   tailscale.com/ipn       0.273s
tailscale> ok   tailscale.com/ipn/ipnlocal      5.455s
tailscale> ok   tailscale.com/ipn/ipnserver     0.336s
tailscale> ok   tailscale.com/ipn/localapi      0.258s
tailscale> ok   tailscale.com/ipn/store 0.186s
tailscale> ?    tailscale.com/ipn/store/awsstore        [no test files]
tailscale> ok   tailscale.com/jsondb    0.165s
tailscale> ok   tailscale.com/k8s-operator      0.222s
tailscale> ok   tailscale.com/k8s-operator/sessionrecording     0.287s
tailscale> ok   tailscale.com/k8s-operator/sessionrecording/spdy        0.258s
tailscale> ok   tailscale.com/k8s-operator/sessionrecording/ws  0.226s
tailscale> ok   tailscale.com/kube/egressservices       0.154s
tailscale> ok   tailscale.com/kube/kubeclient   0.174s
tailscale> ok   tailscale.com/log/filelogger    0.135s
tailscale> ok   tailscale.com/log/sockstatlog   0.204s
tailscale> ok   tailscale.com/logpolicy 0.164s
tailscale> ok   tailscale.com/logtail   2.183s
tailscale> ok   tailscale.com/logtail/filch     0.151s
tailscale> ok   tailscale.com/metrics   0.153s
tailscale> ok   tailscale.com/net/art   0.496s
tailscale> ok   tailscale.com/net/bakedroots    0.149s
tailscale> ok   tailscale.com/net/captivedetection      0.181s
tailscale> ok   tailscale.com/net/connstats     0.191s
tailscale> ok   tailscale.com/net/dns   0.218s
tailscale> ok   tailscale.com/net/dns/publicdns 0.136s
tailscale> ok   tailscale.com/net/dns/recursive 0.161s
tailscale> ok   tailscale.com/net/dns/resolvconffile    0.127s
tailscale> ok   tailscale.com/net/dns/resolver  0.236s
tailscale> ok   tailscale.com/net/dnscache      0.155s
tailscale> ok   tailscale.com/net/dnsfallback   0.192s
tailscale> ok   tailscale.com/net/flowtrack     0.143s
tailscale> ok   tailscale.com/net/ipset 0.148s
tailscale> ok   tailscale.com/net/ktimeout      0.127s
tailscale> ok   tailscale.com/net/memnet        0.460s
tailscale> ok   tailscale.com/net/netcheck      6.289s
tailscale> ?    tailscale.com/net/neterror      [no test files]
tailscale> --- FAIL: TestLikelyHomeRouterIPSyscallExec (0.00s)
tailscale>     interfaces_darwin_test.go:22: syscall() = 192.168.8.1, true, netstat = invalid IP, false
tailscale>     interfaces_darwin_test.go:38: syscall default route interface en0 differs from netstat
tailscale> FAIL
tailscale> FAIL tailscale.com/net/netmon        0.169s
tailscale> FAIL
error: builder for '/nix/store/f4bk0fd68ghvdnhd2q8m9mqcb51k0jyr-tailscale-1.80.3.drv' failed with exit code 1;
       last 25 log lines:
       > ok    tailscale.com/logtail/filch     0.151s
       > ok      tailscale.com/metrics   0.153s
       > ok      tailscale.com/net/art   0.496s
       > ok      tailscale.com/net/bakedroots    0.149s
       > ok      tailscale.com/net/captivedetection      0.181s
       > ok      tailscale.com/net/connstats     0.191s
       > ok      tailscale.com/net/dns   0.218s
       > ok      tailscale.com/net/dns/publicdns 0.136s
       > ok      tailscale.com/net/dns/recursive 0.161s
       > ok      tailscale.com/net/dns/resolvconffile    0.127s
       > ok      tailscale.com/net/dns/resolver  0.236s
       > ok      tailscale.com/net/dnscache      0.155s
       > ok      tailscale.com/net/dnsfallback   0.192s
       > ok      tailscale.com/net/flowtrack     0.143s
       > ok      tailscale.com/net/ipset 0.148s
       > ok      tailscale.com/net/ktimeout      0.127s
       > ok      tailscale.com/net/memnet        0.460s
       > ok      tailscale.com/net/netcheck      6.289s
       > ?       tailscale.com/net/neterror      [no test files]
       > --- FAIL: TestLikelyHomeRouterIPSyscallExec (0.00s)
       >     interfaces_darwin_test.go:22: syscall() = 192.168.8.1, true, netstat = invalid IP, false
       >     interfaces_darwin_test.go:38: syscall default route interface en0 differs from netstat
       > FAIL
       > FAIL      tailscale.com/net/netmon        0.169s
       > FAIL
       For full logs, run 'nix log /nix/store/f4bk0fd68ghvdnhd2q8m9mqcb51k0jyr-tailscale-1.80.3.drv'.
```
