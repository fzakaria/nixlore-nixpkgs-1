From: "crumohr" <crumohr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rek2: fix bugs caused by upstream changes
Date: Fri, 20 Sep 2024 07:19:14 +0000
Message-ID: <342757.c2363003328@nixpkgs.nixlore.dev>
In-Reply-To: <342757@nixpkgs.nixlore.dev>
References: <342757@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/342757#issuecomment-2363003328
X-GitHub-Login: crumohr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thank you for this PR, but I still can't get RKE2 to run with the following `configuration.nix`:
```nix
{ config, pkgs, modulesPath, ... }:

{
    users.mutableUsers = false;

    environment.systemPackages = with pkgs; [
        htop
        procs
        rke2
    ];

    services.openssh.enable = true;

    services.rke2.enable = true;
    services.rke2.role = "server";

    time.timeZone = "Europe/Berlin";

    networking = {
        useDHCP = true;
        useNetworkd = true;
    };

    users.users."root".openssh.authorizedKeys.keys = [
        "ssh-ed25519 XXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXX"
    ];

    system.stateVersion = "24.05";
}
```
```
[root@nixos-demo:~]# rke2 server
WARN[0000] not running in CIS mode
INFO[0000] Applying Pod Security Admission Configuration
INFO[0000] Starting rke2 v1.30.4+rke2r1 (9517ee)
INFO[0000] Managed etcd cluster initializing
INFO[0000] Starting etcd for new cluster, cluster-reset=false
INFO[0000] start
INFO[0000] schedule, now=2024-09-20T09:13:33+02:00, entry=1, next=2024-09-20T12:00:00+02:00
INFO[0000] Running kube-apiserver --advertise-port=6443 --allow-privileged=true --anonymous-auth=false --api-audiences=https://kubernetes.default.svc.cluster.local,rke2 --authorization-mode=Node,RBAC --bind-address=0.0.0.0 --cert-dir=/var/lib/rancher/rke2/server/tls/temporary-certs --client-ca-file=/var/lib/rancher/rke2/server/tls/client-ca.crt --egress-selector-config-file=/var/lib/rancher/rke2/server/etc/egress-selector-config.yaml --enable-admission-plugins=NodeRestriction --enable-aggregator-routing=true --enable-bootstrap-token-auth=true --encryption-provider-config=/var/lib/rancher/rke2/server/cred/encryption-config.json --encryption-provider-config-automatic-reload=true --etcd-cafile=/var/lib/rancher/rke2/server/tls/etcd/server-ca.crt --etcd-certfile=/var/lib/rancher/rke2/server/tls/etcd/client.crt --etcd-keyfile=/var/lib/rancher/rke2/server/tls/etcd/client.key --etcd-servers=https://127.0.0.1:2379 --kubelet-certificate-authority=/var/lib/rancher/rke2/server/tls/server-ca.crt --kubelet-client-certificate=/var/lib/rancher/rke2/server/tls/client-kube-apiserver.crt --kubelet-client-key=/var/lib/rancher/rke2/server/tls/client-kube-apiserver.key --kubelet-preferred-address-types=InternalIP,ExternalIP,Hostname --profiling=false --proxy-client-cert-file=/var/lib/rancher/rke2/server/tls/client-auth-proxy.crt --proxy-client-key-file=/var/lib/rancher/rke2/server/tls/client-auth-proxy.key --requestheader-allowed-names=system:auth-proxy --requestheader-client-ca-file=/var/lib/rancher/rke2/server/tls/request-header-ca.crt --requestheader-extra-headers-prefix=X-Remote-Extra- --requestheader-group-headers=X-Remote-Group --requestheader-username-headers=X-Remote-User --secure-port=6443 --service-account-issuer=https://kubernetes.default.svc.cluster.local --service-account-key-file=/var/lib/rancher/rke2/server/tls/service.key --service-account-signing-key-file=/var/lib/rancher/rke2/server/tls/service.current.key --service-cluster-ip-range=10.43.0.0/16 --service-node-port-range=30000-32767 --storage-backend=etcd3 --tls-cert-file=/var/lib/rancher/rke2/server/tls/serving-kube-apiserver.crt --tls-cipher-suites=TLS_ECDHE_ECDSA_WITH_AES_256_GCM_SHA384,TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384,TLS_ECDHE_ECDSA_WITH_AES_128_GCM_SHA256,TLS_ECDHE_RSA_WITH_AES_128_GCM_SHA256,TLS_ECDHE_ECDSA_WITH_CHACHA20_POLY1305,TLS_ECDHE_RSA_WITH_CHACHA20_POLY1305 --tls-private-key-file=/var/lib/rancher/rke2/server/tls/serving-kube-apiserver.key
INFO[0000] Removed kube-apiserver static pod manifest
INFO[0000] Running kube-scheduler --authentication-kubeconfig=/var/lib/rancher/rke2/server/cred/scheduler.kubeconfig --authorization-kubeconfig=/var/lib/rancher/rke2/server/cred/scheduler.kubeconfig --bind-address=127.0.0.1 --kubeconfig=/var/lib/rancher/rke2/server/cred/scheduler.kubeconfig --profiling=false --secure-port=10259
INFO[0000] Running kube-controller-manager --allocate-node-cidrs=true --authentication-kubeconfig=/var/lib/rancher/rke2/server/cred/controller.kubeconfig --authorization-kubeconfig=/var/lib/rancher/rke2/server/cred/controller.kubeconfig --bind-address=127.0.0.1 --cluster-cidr=10.42.0.0/16 --cluster-signing-kube-apiserver-client-cert-file=/var/lib/rancher/rke2/server/tls/client-ca.nochain.crt --cluster-signing-kube-apiserver-client-key-file=/var/lib/rancher/rke2/server/tls/client-ca.key --cluster-signing-kubelet-client-cert-file=/var/lib/rancher/rke2/server/tls/client-ca.nochain.crt --cluster-signing-kubelet-client-key-file=/var/lib/rancher/rke2/server/tls/client-ca.key --cluster-signing-kubelet-serving-cert-file=/var/lib/rancher/rke2/server/tls/server-ca.nochain.crt --cluster-signing-kubelet-serving-key-file=/var/lib/rancher/rke2/server/tls/server-ca.key --cluster-signing-legacy-unknown-cert-file=/var/lib/rancher/rke2/server/tls/server-ca.nochain.crt --cluster-signing-legacy-unknown-key-file=/var/lib/rancher/rke2/server/tls/server-ca.key --configure-cloud-routes=false --controllers=*,tokencleaner,-service,-route,-cloud-node-lifecycle --kubeconfig=/var/lib/rancher/rke2/server/cred/controller.kubeconfig --profiling=false --root-ca-file=/var/lib/rancher/rke2/server/tls/server-ca.crt --secure-port=10257 --service-account-private-key-file=/var/lib/rancher/rke2/server/tls/service.current.key --service-cluster-ip-range=10.43.0.0/16 --use-service-account-credentials=true
INFO[0000] Running cloud-controller-manager --allocate-node-cidrs=true --authentication-kubeconfig=/var/lib/rancher/rke2/server/cred/cloud-controller.kubeconfig --authorization-kubeconfig=/var/lib/rancher/rke2/server/cred/cloud-controller.kubeconfig --bind-address=127.0.0.1 --cloud-config=/var/lib/rancher/rke2/server/etc/cloud-config.yaml --cloud-provider=rke2 --cluster-cidr=10.42.0.0/16 --configure-cloud-routes=false --controllers=*,-route,-service --feature-gates=CloudDualStackNodeIPs=true --kubeconfig=/var/lib/rancher/rke2/server/cred/cloud-controller.kubeconfig --leader-elect-resource-name=rke2-cloud-controller-manager --node-status-update-frequency=1m0s --profiling=false
INFO[0000] Server node token is available at /var/lib/rancher/rke2/server/token
INFO[0000] Waiting for cri connection: rpc error: code = Unavailable desc = connection error: desc = "transport: Error while dialing: dial unix /run/k3s/containerd/containerd.sock: connect: no such file or directory"
INFO[0000] To join server node to cluster: rke2 server -s https://192.168.250.11:9345 -t ${SERVER_NODE_TOKEN}
INFO[0000] Agent node token is available at /var/lib/rancher/rke2/server/agent-token
INFO[0000] To join agent node to cluster: rke2 agent -s https://192.168.250.11:9345 -t ${AGENT_NODE_TOKEN}
INFO[0000] Wrote kubeconfig /etc/rancher/rke2/rke2.yaml
INFO[0000] Run: rke2 kubectl
INFO[0000] Password verified locally for node nixos-demo
INFO[0000] certificate CN=nixos-demo signed by CN=rke2-server-ca@1726739553: notBefore=2024-09-19 09:52:33 +0000 UTC notAfter=2025-09-20 07:13:34 +0000 UTC
INFO[0000] certificate CN=system:node:nixos-demo,O=system:nodes signed by CN=rke2-client-ca@1726739553: notBefore=2024-09-19 09:52:33 +0000 UTC notAfter=2025-09-20 07:13:34 +0000 UTC
INFO[0001] Module overlay was already loaded
INFO[0001] Module nf_conntrack was already loaded
INFO[0001] Module br_netfilter was already loaded
INFO[0001] Module iptable_nat was already loaded
INFO[0001] Module iptable_filter was already loaded
INFO[0001] Runtime image index.docker.io/rancher/rke2-runtime:v1.30.4-rke2r1 bin and charts directories already exist; skipping extract
INFO[0001] Updated manifest /var/lib/rancher/rke2/server/manifests/rke2-cilium.yaml to set cluster configuration values
INFO[0001] Updated manifest /var/lib/rancher/rke2/server/manifests/rke2-ingress-nginx.yaml to set cluster configuration values
INFO[0001] Updated manifest /var/lib/rancher/rke2/server/manifests/rke2-multus.yaml to set cluster configuration values
INFO[0001] Updated manifest /var/lib/rancher/rke2/server/manifests/rke2-snapshot-controller-crd.yaml to set cluster configuration values
INFO[0001] Updated manifest /var/lib/rancher/rke2/server/manifests/rancher-vsphere-cpi.yaml to set cluster configuration values
INFO[0001] Updated manifest /var/lib/rancher/rke2/server/manifests/rancher-vsphere-csi.yaml to set cluster configuration values
INFO[0001] Updated manifest /var/lib/rancher/rke2/server/manifests/rke2-coredns.yaml to set cluster configuration values
INFO[0001] Updated manifest /var/lib/rancher/rke2/server/manifests/rke2-metrics-server.yaml to set cluster configuration values
INFO[0001] Updated manifest /var/lib/rancher/rke2/server/manifests/rke2-traefik.yaml to set cluster configuration values
INFO[0001] Updated manifest /var/lib/rancher/rke2/server/manifests/rke2-canal.yaml to set cluster configuration values
INFO[0001] Updated manifest /var/lib/rancher/rke2/server/manifests/rke2-flannel.yaml to set cluster configuration values
INFO[0001] Updated manifest /var/lib/rancher/rke2/server/manifests/rke2-snapshot-controller.yaml to set cluster configuration values
INFO[0001] Updated manifest /var/lib/rancher/rke2/server/manifests/rke2-snapshot-validation-webhook.yaml to set cluster configuration values
INFO[0001] Updated manifest /var/lib/rancher/rke2/server/manifests/rke2-traefik-crd.yaml to set cluster configuration values
INFO[0001] Updated manifest /var/lib/rancher/rke2/server/manifests/harvester-cloud-provider.yaml to set cluster configuration values
INFO[0001] Updated manifest /var/lib/rancher/rke2/server/manifests/harvester-csi-driver.yaml to set cluster configuration values
INFO[0001] Updated manifest /var/lib/rancher/rke2/server/manifests/rke2-calico-crd.yaml to set cluster configuration values
INFO[0001] Updated manifest /var/lib/rancher/rke2/server/manifests/rke2-calico.yaml to set cluster configuration values
INFO[0001] Logging containerd to /var/lib/rancher/rke2/agent/containerd/containerd.log
INFO[0001] Running containerd -c /var/lib/rancher/rke2/agent/etc/containerd/config.toml -a /run/k3s/containerd/containerd.sock --state /run/k3s/containerd --root /var/lib/rancher/rke2/agent/containerd
INFO[0002] containerd is now running
INFO[0002] Pulling images from /var/lib/rancher/rke2/agent/images/cloud-controller-manager-image.txt
INFO[0002] Image index.docker.io/rancher/rke2-cloud-provider:v1.29.3-build20240515 has already been pulled
INFO[0002] Imported docker.io/rancher/rke2-cloud-provider:v1.29.3-build20240515
INFO[0002] Imported images from /var/lib/rancher/rke2/agent/images/cloud-controller-manager-image.txt in 1.522897ms
INFO[0002] Pulling images from /var/lib/rancher/rke2/agent/images/etcd-image.txt
INFO[0002] Pulling image index.docker.io/rancher/hardened-etcd:v3.5.13-k3s1-build20240418
ERRO[0002] Error encountered while importing /var/lib/rancher/rke2/agent/images/etcd-image.txt: failed to pull images from /var/lib/rancher/rke2/agent/images/etcd-image.txt: rpc error: code = NotFound desc = failed to pull and unpack image "docker.io/rancher/hardened-etcd:v3.5.13-k3s1-build20240418": failed to resolve reference "docker.io/rancher/hardened-etcd:v3.5.13-k3s1-build20240418": docker.io/rancher/hardened-etcd:v3.5.13-k3s1-build20240418: not found
INFO[0002] Pulling images from /var/lib/rancher/rke2/agent/images/kube-apiserver-image.txt
INFO[0002] Image index.docker.io/rancher/hardened-kubernetes:v1.30.4-rke2r1-build20240815 has already been pulled
INFO[0002] Imported docker.io/rancher/hardened-kubernetes:v1.30.4-rke2r1-build20240815
INFO[0002] Imported images from /var/lib/rancher/rke2/agent/images/kube-apiserver-image.txt in 1.260728ms
INFO[0002] Pulling images from /var/lib/rancher/rke2/agent/images/kube-controller-manager-image.txt
INFO[0002] Image index.docker.io/rancher/hardened-kubernetes:v1.30.4-rke2r1-build20240815 has already been pulled
INFO[0002] Imported docker.io/rancher/hardened-kubernetes:v1.30.4-rke2r1-build20240815
INFO[0002] Imported images from /var/lib/rancher/rke2/agent/images/kube-controller-manager-image.txt in 1.029099ms
INFO[0002] Pulling images from /var/lib/rancher/rke2/agent/images/kube-proxy-image.txt
INFO[0002] Image index.docker.io/rancher/hardened-kubernetes:v1.30.4-rke2r1-build20240815 has already been pulled
INFO[0002] Imported docker.io/rancher/hardened-kubernetes:v1.30.4-rke2r1-build20240815
INFO[0002] Imported images from /var/lib/rancher/rke2/agent/images/kube-proxy-image.txt in 442.389µs
INFO[0002] Pulling images from /var/lib/rancher/rke2/agent/images/kube-scheduler-image.txt
INFO[0002] Image index.docker.io/rancher/hardened-kubernetes:v1.30.4-rke2r1-build20240815 has already been pulled
INFO[0002] Imported docker.io/rancher/hardened-kubernetes:v1.30.4-rke2r1-build20240815
INFO[0002] Imported images from /var/lib/rancher/rke2/agent/images/kube-scheduler-image.txt in 458.32µs
INFO[0002] Pulling images from /var/lib/rancher/rke2/agent/images/runtime-image.txt
INFO[0002] Image index.docker.io/rancher/rke2-runtime:v1.30.4-rke2r1 has already been pulled
INFO[0002] Imported docker.io/rancher/rke2-runtime:v1.30.4-rke2r1
INFO[0002] Imported images from /var/lib/rancher/rke2/agent/images/runtime-image.txt in 1.023558ms
INFO[0002] Connecting to proxy                           url="wss://127.0.0.1:9345/v1-rke2/connect"
INFO[0002] Creating rke2-cert-monitor event broadcaster
INFO[0002] Running kubelet --address=0.0.0.0 --alsologtostderr=false --anonymous-auth=false --authentication-token-webhook=true --authorization-mode=Webhook --cgroup-driver=cgroupfs --client-ca-file=/var/lib/rancher/rke2/agent/client-ca.crt --cloud-provider=external --cluster-dns=10.43.0.10 --cluster-domain=cluster.local --container-runtime-endpoint=unix:///run/k3s/containerd/containerd.sock --containerd=/run/k3s/containerd/containerd.sock --eviction-hard=imagefs.available<5%,nodefs.available<5% --eviction-minimum-reclaim=imagefs.available=10%,nodefs.available=10% --fail-swap-on=false --feature-gates=CloudDualStackNodeIPs=true --healthz-bind-address=127.0.0.1 --hostname-override=nixos-demo --kubeconfig=/var/lib/rancher/rke2/agent/kubelet.kubeconfig --kubelet-cgroups=/rke2 --log-file=/var/lib/rancher/rke2/agent/logs/kubelet.log --log-file-max-size=50 --logtostderr=false --node-ip=192.168.250.11 --node-labels= --pod-manifest-path=/var/lib/rancher/rke2/agent/pod-manifests --read-only-port=0 --resolv-conf=/run/systemd/resolve/resolv.conf --serialize-image-pulls=false --stderrthreshold=FATAL --tls-cert-file=/var/lib/rancher/rke2/agent/serving-kubelet.crt --tls-private-key-file=/var/lib/rancher/rke2/agent/serving-kubelet.key
INFO[0002] Handling backend connection request [nixos-demo]
INFO[0002] Remotedialer connected to proxy               url="wss://127.0.0.1:9345/v1-rke2/connect"
ERRO[0002] Sending HTTP 503 response to 127.0.0.1:50022: runtime core not ready
INFO[0002] Running kube-proxy --cluster-cidr=10.42.0.0/16 --conntrack-max-per-core=0 --conntrack-tcp-timeout-close-wait=0s --conntrack-tcp-timeout-established=0s --healthz-bind-address=127.0.0.1 --hostname-override=nixos-demo --kubeconfig=/var/lib/rancher/rke2/agent/kubeproxy.kubeconfig --proxy-mode=iptables
INFO[0020] Pod for etcd not synced (waiting for termination of old pod sandbox), retrying
{"level":"warn","ts":"2024-09-20T09:14:03.972654+0200","logger":"etcd-client","caller":"v3@v3.5.13/retry_interceptor.go:62","msg":"retrying of unary invoker failed","target":"etcd-endpoints://0xc000cfc000/127.0.0.1:2379","attempt":0,"error":"rpc error: code = DeadlineExceeded desc = latest balancer error: last connection error: connection error: desc = \"transport: Error while dialing: dial tcp 127.0.0.1:2379: connect: connection refused\""}
INFO[0030] Failed to test data store connection: context deadline exceeded
INFO[0030] Waiting for etcd server to become available
INFO[0030] Waiting for API server to become available
{"level":"warn","ts":"2024-09-20T09:14:06.778373+0200","logger":"etcd-client","caller":"v3@v3.5.13/retry_interceptor.go:62","msg":"retrying of unary invoker failed","target":"etcd-endpoints://0xc000cfc000/127.0.0.1:2379","attempt":0,"error":"rpc error: code = DeadlineExceeded desc = latest balancer error: last connection error: connection error: desc = \"transport: Error while dialing: dial tcp 127.0.0.1:2379: connect: connection refused\""}
ERRO[0032] Failed to check local etcd status for learner management: context deadline exceeded
INFO[0040] Pod for etcd not synced (waiting for termination of old pod sandbox), retrying
{"level":"warn","ts":"2024-09-20T09:14:21.778499+0200","logger":"etcd-client","caller":"v3@v3.5.13/retry_interceptor.go:62","msg":"retrying of unary invoker failed","target":"etcd-endpoints://0xc000cfc000/127.0.0.1:2379","attempt":0,"error":"rpc error: code = DeadlineExceeded desc = latest balancer error: last connection error: connection error: desc = \"transport: Error while dialing: dial tcp 127.0.0.1:2379: connect: connection refused\""}
ERRO[0047] Failed to check local etcd status for learner management: context deadline exceeded
INFO[0060] Waiting for etcd server to become available
INFO[0060] Waiting for API server to become available
INFO[0060] Pod for etcd not synced (waiting for termination of old pod sandbox), retrying
{"level":"warn","ts":"2024-09-20T09:14:36.778626+0200","logger":"etcd-client","caller":"v3@v3.5.13/retry_interceptor.go:62","msg":"retrying of unary invoker failed","target":"etcd-endpoints://0xc000cfc000/127.0.0.1:2379","attempt":0,"error":"rpc error: code = DeadlineExceeded desc = latest balancer error: last connection error: connection error: desc = \"transport: Error while dialing: dial tcp 127.0.0.1:2379: connect: connection refused\""}
ERRO[0062] Failed to check local etcd status for learner management: context deadline exceeded
{"level":"warn","ts":"2024-09-20T09:14:38.972818+0200","logger":"etcd-client","caller":"v3@v3.5.13/retry_interceptor.go:62","msg":"retrying of unary invoker failed","target":"etcd-endpoints://0xc000cfc000/127.0.0.1:2379","attempt":0,"error":"rpc error: code = DeadlineExceeded desc = latest balancer error: last connection error: connection error: desc = \"transport: Error while dialing: dial tcp 127.0.0.1:2379: connect: connection refused\""}
INFO[0065] Failed to test data store connection: context deadline exceeded
{"level":"warn","ts":"2024-09-20T09:14:51.778788+0200","logger":"etcd-client","caller":"v3@v3.5.13/retry_interceptor.go:62","msg":"retrying of unary invoker failed","target":"etcd-endpoints://0xc000cfc000/127.0.0.1:2379","attempt":0,"error":"rpc error: code = DeadlineExceeded desc = latest balancer error: last connection error: connection error: desc = \"transport: Error while dialing: dial tcp 127.0.0.1:2379: connect: connection refused\""}
ERRO[0077] Failed to check local etcd status for learner management: context deadline exceeded
INFO[0080] Pod for etcd is synced
INFO[0090] Waiting for etcd server to become available
INFO[0090] Waiting for API server to become available
{"level":"warn","ts":"2024-09-20T09:15:06.778939+0200","logger":"etcd-client","caller":"v3@v3.5.13/retry_interceptor.go:62","msg":"retrying of unary invoker failed","target":"etcd-endpoints://0xc000cfc000/127.0.0.1:2379","attempt":0,"error":"rpc error: code = DeadlineExceeded desc = latest balancer error: last connection error: connection error: desc = \"transport: Error while dialing: dial tcp 127.0.0.1:2379: connect: connection refused\""}
ERRO[0092] Failed to check local etcd status for learner management: context deadline exceeded
{"level":"warn","ts":"2024-09-20T09:15:13.972973+0200","logger":"etcd-client","caller":"v3@v3.5.13/retry_interceptor.go:62","msg":"retrying of unary invoker failed","target":"etcd-endpoints://0xc000cfc000/127.0.0.1:2379","attempt":0,"error":"rpc error: code = DeadlineExceeded desc = latest balancer error: last connection error: connection error: desc = \"transport: Error while dialing: dial tcp 127.0.0.1:2379: connect: connection refused\""}
INFO[0100] Failed to test data store connection: context deadline exceeded
{"level":"warn","ts":"2024-09-20T09:15:21.779139+0200","logger":"etcd-client","caller":"v3@v3.5.13/retry_interceptor.go:62","msg":"retrying of unary invoker failed","target":"etcd-endpoints://0xc000cfc000/127.0.0.1:2379","attempt":0,"error":"rpc error: code = DeadlineExceeded desc = latest balancer error: last connection error: connection error: desc = \"transport: Error while dialing: dial tcp 127.0.0.1:2379: connect: connection refused\""}
ERRO[0107] Failed to check local etcd status for learner management: context deadline exceeded
INFO[0120] Waiting for etcd server to become available
INFO[0120] Waiting for API server to become available
{"level":"warn","ts":"2024-09-20T09:15:36.779468+0200","logger":"etcd-client","caller":"v3@v3.5.13/retry_interceptor.go:62","msg":"retrying of unary invoker failed","target":"etcd-endpoints://0xc000cfc000/127.0.0.1:2379","attempt":0,"error":"rpc error: code = DeadlineExceeded desc = latest balancer error: last connection error: connection error: desc = \"transport: Error while dialing: dial tcp 127.0.0.1:2379: connect: connection refused\""}
ERRO[0122] Failed to check local etcd status for learner management: context deadline exceeded
{"level":"warn","ts":"2024-09-20T09:15:48.973224+0200","logger":"etcd-client","caller":"v3@v3.5.13/retry_interceptor.go:62","msg":"retrying of unary invoker failed","target":"etcd-endpoints://0xc000cfc000/127.0.0.1:2379","attempt":0,"error":"rpc error: code = DeadlineExceeded desc = latest balancer error: last connection error: connection error: desc = \"transport: Error while dialing: dial tcp 127.0.0.1:2379: connect: connection refused\""}
INFO[0135] Failed to test data store connection: context deadline exceeded
{"level":"warn","ts":"2024-09-20T09:15:51.779684+0200","logger":"etcd-client","caller":"v3@v3.5.13/retry_interceptor.go:62","msg":"retrying of unary invoker failed","target":"etcd-endpoints://0xc000cfc000/127.0.0.1:2379","attempt":0,"error":"rpc error: code = DeadlineExceeded desc = latest balancer error: last connection error: connection error: desc = \"transport: Error while dialing: dial tcp 127.0.0.1:2379: connect: connection refused\""}
ERRO[0137] Failed to check local etcd status for learner management: context deadline exceeded
INFO[0150] Waiting for etcd server to become available
INFO[0150] Waiting for API server to become available
{"level":"warn","ts":"2024-09-20T09:16:06.779965+0200","logger":"etcd-client","caller":"v3@v3.5.13/retry_interceptor.go:62","msg":"retrying of unary invoker failed","target":"etcd-endpoints://0xc000cfc000/127.0.0.1:2379","attempt":0,"error":"rpc error: code = DeadlineExceeded desc = latest balancer error: last connection error: connection error: desc = \"transport: Error while dialing: dial tcp 127.0.0.1:2379: connect: connection refused\""}
ERRO[0152] Failed to check local etcd status for learner management: context deadline exceeded
{"level":"warn","ts":"2024-09-20T09:16:21.780156+0200","logger":"etcd-client","caller":"v3@v3.5.13/retry_interceptor.go:62","msg":"retrying of unary invoker failed","target":"etcd-endpoints://0xc000cfc000/127.0.0.1:2379","attempt":0,"error":"rpc error: code = DeadlineExceeded desc = latest balancer error: last connection error: connection error: desc = \"transport: Error while dialing: dial tcp 127.0.0.1:2379: connect: connection refused\""}
ERRO[0167] Failed to check local etcd status for learner management: context deadline exceeded
{"level":"warn","ts":"2024-09-20T09:16:23.973443+0200","logger":"etcd-client","caller":"v3@v3.5.13/retry_interceptor.go:62","msg":"retrying of unary invoker failed","target":"etcd-endpoints://0xc000cfc000/127.0.0.1:2379","attempt":0,"error":"rpc error: code = DeadlineExceeded desc = latest balancer error: last connection error: connection error: desc = \"transport: Error while dialing: dial tcp 127.0.0.1:2379: connect: connection refused\""}
INFO[0170] Failed to test data store connection: context deadline exceeded
INFO[0180] Waiting for etcd server to become available
INFO[0180] Waiting for API server to become available
{"level":"warn","ts":"2024-09-20T09:16:36.780374+0200","logger":"etcd-client","caller":"v3@v3.5.13/retry_interceptor.go:62","msg":"retrying of unary invoker failed","target":"etcd-endpoints://0xc000cfc000/127.0.0.1:2379","attempt":0,"error":"rpc error: code = DeadlineExceeded desc = latest balancer error: last connection error: connection error: desc = \"transport: Error while dialing: dial tcp 127.0.0.1:2379: connect: connection refused\""}
ERRO[0182] Failed to check local etcd status for learner management: context deadline exceeded
{"level":"warn","ts":"2024-09-20T09:16:51.780584+0200","logger":"etcd-client","caller":"v3@v3.5.13/retry_interceptor.go:62","msg":"retrying of unary invoker failed","target":"etcd-endpoints://0xc000cfc000/127.0.0.1:2379","attempt":0,"error":"rpc error: code = DeadlineExceeded desc = latest balancer error: last connection error: connection error: desc = \"transport: Error while dialing: dial tcp 127.0.0.1:2379: connect: connection refused\""}
ERRO[0197] Failed to check local etcd status for learner management: context deadline exceeded
{"level":"warn","ts":"2024-09-20T09:16:58.97358+0200","logger":"etcd-client","caller":"v3@v3.5.13/retry_interceptor.go:62","msg":"retrying of unary invoker failed","target":"etcd-endpoints://0xc000cfc000/127.0.0.1:2379","attempt":0,"error":"rpc error: code = DeadlineExceeded desc = latest balancer error: last connection error: connection error: desc = \"transport: Error while dialing: dial tcp 127.0.0.1:2379: connect: connection refused\""}
INFO[0205] Failed to test data store connection: context deadline exceeded
INFO[0210] Waiting for etcd server to become available
INFO[0210] Waiting for API server to become available
{"level":"warn","ts":"2024-09-20T09:17:06.780742+0200","logger":"etcd-client","caller":"v3@v3.5.13/retry_interceptor.go:62","msg":"retrying of unary invoker failed","target":"etcd-endpoints://0xc000cfc000/127.0.0.1:2379","attempt":0,"error":"rpc error: code = DeadlineExceeded desc = latest balancer error: last connection error: connection error: desc = \"transport: Error while dialing: dial tcp 127.0.0.1:2379: connect: connection refused\""}
ERRO[0212] Failed to check local etcd status for learner management: context deadline exceeded
^C{"level":"warn","ts":"2024-09-20T09:17:06.966652+0200","logger":"etcd-client","caller":"v3@v3.5.13/retry_interceptor.go:62","msg":"retrying of unary invoker failed","target":"etcd-endpoints://0xc000cfc000/127.0.0.1:2379","attempt":0,"error":"rpc error: code = Canceled desc = latest balancer error: last connection error: connection error: desc = \"transport: Error while dialing: dial tcp 127.0.0.1:2379: connect: connection refused\""}
```
