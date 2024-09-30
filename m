From: "deefdragon" <deefdragon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: No method to pass created kubeconfig to flannel when deploying kubernetes without using `roles=["node"]`
Date: Mon, 30 Sep 2024 02:03:28 +0000
Message-ID: <345400@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/345400
X-GitHub-Login: deefdragon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
when configuring services.flannel as part of the kubernetes deployment not using roles/easycert, I need to pass in a kubeconfig, but have been unable to determine how to get the kubeconfig generated in the kubelet section without passing in IE `/nix/store/51ay860f03w28l6rgcvhayi0ws9j1nzj-kubelet-kubeconfig` to it directly

### Steps To Reproduce

The portion of my configuration.nix of the node that is relevent to k8s, and flannel.
```nix
  services.kubernetes = {
    # roles = ["node"];
    masterAddress = "<master ip>";
    apiserverAddress = "https://<master ip>:6443";

    easyCerts = false;

    kubeconfig = {
      caFile = "/var/lib/kubelet/pki/ca.crt";
      certFile = "/var/lib/kubelet/pki/kubelet.crt";
      keyFile = "/var/lib/kubelet/pki/kubelet.key";
      server = "https://<master ip>:6443";
    };
    flannel.enable = true;
    flannel.openFirewallPorts = true;
    dataDir = "/var/lib/kubelet";
    kubelet = {
      enable = true;
      unschedulable = false;
      hostname = (builtins.readFile "/var/lib/kubelet/hostname");
      clusterDns = "10.96.0.10";
      clusterDomain = "<domain>";
      extraOpts =
        "--node-labels=node.kubernetes.io/instance-type=nixos --fail-swap-on=false";

      clientCaFile = "/var/lib/kubelet/pki/ca.crt";
      tlsKeyFile = "/var/lib/kubelet/pki/kubelet.key";
      tlsCertFile = "/var/lib/kubelet/pki/kubelet.crt";
      kubeconfig = {
        caFile = "/var/lib/kubelet/pki/ca.crt";
        certFile = "/var/lib/kubelet/pki/kubelet.crt";
        keyFile = "/var/lib/kubelet/pki/kubelet.key";
        server = "https://<master IP>:6443";
      };
      cni.config = [{
        name = "cbr0";
        type = "flannel";
        cniVersion = "0.3.1";
        delegate = {
          hairpinMode = true;
          isDefaultGateway = true;
          bridge = "mynet";
        };
      }];
    };

    package = pkgs.kubernetes.overrideAttrs (old: rec {
      version = "1.31.1";
      src = pkgs.fetchFromGitHub {
        owner = "kubernetes";
        repo = "kubernetes";
        rev = "v${version}";
        hash = "sha256-WCHdNGai4Eta1/jV71JPcxJdWOn7wHiHB1NHJRoE/SU=";
      };
    });
    # use coredns
    addons.dns.enable = true;
    addons.dns.clusterDomain = "<domain>";
  };
  services.flannel = {
    kubeconfig =
      "/nix/store/6qypix3nzp71yzaxxg2in9b24zhjlcvs-kubelet-kubeconfig"; # This is what I have to do currently to set the kubeconfig for flannel.
    network = "10.244.0.0/16";
    storageBackend = "kubernetes";
  };
```
### Expected behavior
Some way to pass the kubeconfig generated for the kubelet to `service.flannel.kubeconfig`, or some automatic passing when using `flannel.enable`

### Additional context

I am attempting to migrate my existing, kubeadm constructed Kubernetes cluster to Nixos. I've managed to get the node to show up in the list of nodes after reading a lot of low level k8s/the-hard-way docs etc, and its successfully taking some containers, but I have been unable to get flannel to start without `kubeconfig = "/nix/store/51ay860f03w28l6rgcvhayi0ws9j1nzj-kubelet-kubeconfig";`.

Ive not been able to get logs for any of the containers started on my nixos node without sshing into the node directly. Nor have I been able to get any metrics from the prometheus exporter. I assume both of those to be related to flannel not functioning properly as, when attempting to port forward the prometheus node for manual inspection, the connection fails.

### Notify maintainers

@johanot
@offlinehacker
@saschagrunert
@srhb

### Metadata
```console
[root@489f56:/etc/nixos]# nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.6.40, NixOS, 24.05 (Uakari), 24.05.2933.c716603a63ac`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.5`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

```
---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/345400
