From: "musjj" <musjj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: k3d: failed to find cpuset cgroup (v2)
Date: Tue, 25 Feb 2025 17:00:43 +0000
Message-ID: <385044.c2682670249@nixpkgs.nixlore.dev>
In-Reply-To: <385044@nixpkgs.nixlore.dev>
References: <385044@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/385044#issuecomment-2682670249
X-GitHub-Login: musjj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The issue turned out to be related to rootless Docker. Adding this to my config helped fix the issue:

```nix
systemd.services."user@".serviceConfig.Delegate = "cpu cpuset io memory pids";
```

Another issue I was having was this [error](https://github.com/k3d-io/k3d/issues/1178):

```bash
open /dev/kmsg: operation not permitted
```

To fix it, I had to enable the [`KubletInUserNameSpace` feature flag](https://kubernetes.io/docs/tasks/administer-cluster/kubelet-in-userns/#:~:text=enable%20the%20kubeletinusernamespace%20feature%20gate). For it to work, I had to fetch a newer version (`v1.32.1-k3s1`) of the k3s image, because the [hardcoded](https://github.com/k3d-io/k3d/issues/1560) one (`v1.21.7-k3s1`) is very outdated. To override it:

```nix
k3d.override {
  k3sVersion = "1.32.1-k3s1";
}
```

The final command for creating a new cluster is:

```bash
k3d cluster create --k3s-arg '--kubelet-arg=feature-gates=KubeletInUserNamespace=true@server:*' mycluster
```
