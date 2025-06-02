From: "SpiderUnderUrBed" <SpiderUnderUrBed@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/services.kubernetes.addons.dns: Pulls amd64 image on aarch64/arm64
Date: Mon, 02 Jun 2025 08:54:23 +0000
Message-ID: <398895.c2929518594@nixpkgs.nixlore.dev>
In-Reply-To: <398895@nixpkgs.nixlore.dev>
References: <398895@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/398895#issuecomment-2929518594
X-GitHub-Login: SpiderUnderUrBed
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hello @MaienM and @m4r1vs
I suspect I am getting the same issue, but the other way around, its pulling arm64 or aarch64 images on itself, which its a x86_64 node, as my master node is my raspberrypi. Here is the configuration:
https://pastebin.com/1XFg3S0c
I do not know if it affects me the same way, or what the fix would be in my case, given that the main way it joins is:
```

    K8S_TOKEN=$(${pkgs.coreutils}/bin/cat ${config.secrets.k8stoken.file})
    ${pkgs.coreutils}/bin/echo "Joining Kubernetes cluster..."
    exec ${pkgs.k3s}/bin/k3s agent \
      --server https://${managerIp}:6443 \
      --token "$K8S_TOKEN" \
      #--docker \
      #--node-name $(${pkgs.coreutils}/bin/hostname) \
      #--with-node-id

```
I think it might be related with containerd, as I just tried enabling it manually, as previously it would not work, anyways, i do not know what the fix would be in my case and would like help:
```
spiderunderurbed@raspberrypi:~ $ kubectl get nodes -o wide
NAME          STATUS   ROLES                  AGE    VERSION        INTERNAL-IP     EXTERNAL-IP   OS-IMAGE                         KERNEL-VERSION       CONTAINER-RUNTIME
extranuc      Ready    <none>                 111m   v1.32.3+k3s1   192.168.68.38   <none>        NixOS 25.05 (Warbler)            6.14.2               containerd://2.0.4+unknown
raspberrypi   Ready    control-plane,master   2d1h   v1.32.5+k3s1   192.168.68.77   <none>        Debian GNU/Linux 12 (bookworm)   6.12.30+rpt-rpi-v8   containerd://2.0.5-k3s1.32
spiderunderurbed@raspberrypi:~ $ uname -m
aarch64
spiderunderurbed@raspberrypi:~ $ 

```
Other node:
```
[spiderunderurbed@extranuc:~]$ uname -m
x86_64

```
(note, this is when i scale coredns to 2 replicas, I would assume they would check architecture but I could be wrong, this is necessary as the node without its own replica of coredns wont work)
