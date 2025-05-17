From: "yellowhat" <yellowhat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: k3s: failed to prepare subPath
Date: Sat, 17 May 2025 16:34:57 +0000
Message-ID: <408044@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/408044
X-GitHub-Login: yellowhat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.05)

### Describe the bug

> I am selecting the k3s package as I am not sure which package to blame as I get the same issue also using kubernetes and I am still running `git bisect`

Hi,
I am running a:

* single-node k3s cluster
* single-node k8s cluster

in both cases after updating from [979daf34c8cacebcd917d540070b52a3c2b9b16e](https://github.com/NixOS/nixpkgs/commit/979daf34c8cacebcd917d540070b52a3c2b9b16e) (nixos-unstable) to something newer (still running `git bisect`), pods that uses a `subPath` are in `CreateConfigurationError` state.

Reverting fixes the problem.

I managed to create a minimal `flake.nix` to reproduce the issue.

### Steps to reproduce

* `flake.nix`:

    flake.nix
```nix
{
  description = "Test k3s";

  inputs = {
    nixpkgs.url = "github:NixOS/nixpkgs/nixos-unstable";
  };

  outputs =
    { nixpkgs, ... }:
    {
      nixosConfigurations.test = nixpkgs.lib.nixosSystem {
        system = "x86_64-linux";
        modules = [
          {
            system.stateVersion = "25.05";

            services.k3s = {
              enable = true;
              # No need to download/run extra pods
              extraFlags = [
                "--disable-cloud-controller"
                "--disable-network-policy"
                "--disable=metrics-server"
                "--disable=traefik"
                "--disable=servicelb"
                "--disable=local-storage"
              ];
            };

            virtualisation.vmVariant = {
              # ssh using empty password as root
              services.openssh = {
                enable = true;
                settings = {
                  PermitRootLogin = "yes";
                  PasswordAuthentication = true;
                  PermitEmptyPasswords = "yes";
                  UsePAM = false;
                };
              };
              users.mutableUsers = false;
              users.users.root.hashedPassword = "";

              virtualisation = {
                memorySize = 4096;
                cores = 2;
                forwardPorts = [
                  { from = "host"; host.port = 22; guest.port = 22; }
                ];
              };
            };

          }
        ];
      };
    };
}
```
* Run VM:
```bash
nix run .#nixosConfigurations.test.config.system.build.vm \
    --print-build-logs
```
* Apply the following yaml:
```yaml
---
apiVersion: v1
kind: Pod
metadata:
  name: pod
spec:
  containers:
    - name: nginx
      image: public.ecr.aws/nginx/nginx:latest
      volumeMounts:
        - name: shared
          mountPath: /tmp/shared
          subPath: shared
  volumes:
    - name: shared
      hostPath:
        path: /tmp
        type: Directory
```
### Expected behaviour

`pod` is in `Running` state

### Screenshots

_No response_

### Relevant log output
```
$ kubectl describe pods pod
...
Events:
  Type     Reason     Age               From               Message
  ----     ------     ----              ----               -------
  Normal   Scheduled  25s               default-scheduler  Successfully assigned default/pod to nixos
  Normal   Pulled     24s               kubelet            Successfully pulled image "public.ecr.aws/nginx/nginx:latest" in 691ms (691ms including waiting). Image size: 73306371 bytes.
  Normal   Pulled     23s               kubelet            Successfully pulled image "public.ecr.aws/nginx/nginx:latest" in 760ms (760ms including waiting). Image size: 73306371 bytes.
  Normal   Pulling    9s (x3 over 25s)  kubelet            Pulling image "public.ecr.aws/nginx/nginx:latest"
  Warning  Failed     9s (x3 over 24s)  kubelet            Error: failed to prepare subPath for volumeMount "shared" of container "nginx"
  Normal   Pulled     9s                kubelet            Successfully pulled image "public.ecr.aws/nginx/nginx:latest" in 700ms (700ms including waiting). Image size: 73306371 bytes.
```
```
# journalctl -u k3s -f
May 17 16:32:03 nixos k3s[927]:        dmesg(1) may have more information after failed mount system call.
May 17 16:32:03 nixos k3s[927]: E0517 16:32:03.967271     927 kubelet_pods.go:364] "Failed to prepare subPath for volumeMount of the container" err=<
May 17 16:32:03 nixos k3s[927]:         error mounting /tmp/shared: mount failed: exit status 32
May 17 16:32:03 nixos k3s[927]:         Mounting command: mount
May 17 16:32:03 nixos k3s[927]:         Mounting arguments: --no-canonicalize -o bind /proc/927/fd/206 /var/lib/kubelet/pods/f2cf64f4-4326-4e4d-9718-66c91420ddb2/volume-subpaths/shared/nginx/0
May 17 16:32:03 nixos k3s[927]:         Output: mount: /var/lib/kubelet/pods/f2cf64f4-4326-4e4d-9718-66c91420ddb2/volume-subpaths/shared/nginx/0: wrong fs type, bad option, bad superblock on /proc/927/fd/206, missing codepage or helper program, or other error.
May 17 16:32:03 nixos k3s[927]:                dmesg(1) may have more information after failed mount system call.
May 17 16:32:03 nixos k3s[927]:  > containerName="nginx" volumeMountName="shared"
May 17 16:32:03 nixos k3s[927]: E0517 16:32:03.967330     927 kuberuntime_manager.go:1341] "Unhandled Error" err="container &Container{Name:nginx,Image:public.ecr.aws/nginx/nginx:latest,Command:[],Args:[],WorkingDir:,Ports:[]ContainerPort{},Env:[]EnvVar{},Resources:ResourceRequirements{Limits:ResourceList{},Requests:ResourceList{},Claims:[]ResourceClaim{},},VolumeMounts:[]VolumeMount{VolumeMount{Name:shared,ReadOnly:false,MountPath:/tmp/shared,SubPath:shared,MountPropagation:nil,SubPathExpr:,RecursiveReadOnly:nil,},VolumeMount{Name:kube-api-access-v85hz,ReadOnly:true,MountPath:/var/run/secrets/kubernetes.io/serviceaccount,SubPath:,MountPropagation:nil,SubPathExpr:,RecursiveReadOnly:nil,},},LivenessProbe:nil,ReadinessProbe:nil,Lifecycle:nil,TerminationMessagePath:/dev/termination-log,ImagePullPolicy:Always,SecurityContext:nil,Stdin:false,StdinOnce:false,TTY:false,EnvFrom:[]EnvFromSource{},TerminationMessagePolicy:File,VolumeDevices:[]VolumeDevice{},StartupProbe:nil,ResizePolicy:[]ContainerResizePolicy{},RestartPolicy:nil,} start failed in pod pod_default(f2cf64f4-4326-4e4d-9718-66c91420ddb2): CreateContainerConfigError: failed to prepare subPath for volumeMount \"shared\" of container \"nginx\""
May 17 16:32:03 nixos k3s[927]: E0517 16:32:03.968423     927 pod_workers.go:1301] "Error syncing pod, skipping" err="failed to \"StartContainer\" for \"nginx\" with CreateContainerConfigError: \"failed to prepare subPath for volumeMount \\\"shared\\\" of container \\\"nginx\\\"\"" pod="default/pod" podUID="f2cf64f4-4326-4e4d-9718-66c91420ddb2"
```
```
# dmesg
[  212.356080] refused connection: IN=cni0 OUT= PHYSIN=veth7cd761a4 MAC=92:88:4b:06:da:71:86:c5:f6:25:13:62:08:00 SRC=10.42.0.2 DST=10.0.2.15 LEN=60 TOS=0x00 PREC=0x00 TTL=64 ID=63732 DF PROTO=TCP SPT=49834 DPT=6443 WINDOW=64860 RES=0x00 SYN URGP=0 
[  212.745938] refused connection: IN=cni0 OUT= PHYSIN=veth7cd761a4 MAC=92:88:4b:06:da:71:86:c5:f6:25:13:62:08:00 SRC=10.42.0.2 DST=10.0.2.15 LEN=60 TOS=0x00 PREC=0x00 TTL=64 ID=37130 DF PROTO=TCP SPT=49822 DPT=6443 WINDOW=64860 RES=0x00 SYN URGP=0 
[  213.385828] refused connection: IN=cni0 OUT= PHYSIN=veth7cd761a4 MAC=92:88:4b:06:da:71:86:c5:f6:25:13:62:08:00 SRC=10.42.0.2 DST=10.0.2.15 LEN=60 TOS=0x00 PREC=0x00 TTL=64 ID=63733 DF PROTO=TCP SPT=49834 DPT=6443 WINDOW=64860 RES=0x00 SYN URGP=0 
[  213.770010] refused connection: IN=cni0 OUT= PHYSIN=veth7cd761a4 MAC=92:88:4b:06:da:71:86:c5:f6:25:13:62:08:00 SRC=10.42.0.2 DST=10.0.2.15 LEN=60 TOS=0x00 PREC=0x00 TTL=64 ID=37131 DF PROTO=TCP SPT=49822 DPT=6443 WINDOW=64860 RES=0x00 SYN URGP=0 
[  214.409894] refused connection: IN=cni0 OUT= PHYSIN=veth7cd761a4 MAC=92:88:4b:06:da:71:86:c5:f6:25:13:62:08:00 SRC=10.42.0.2 DST=10.0.2.15 LEN=60 TOS=0x00 PREC=0x00 TTL=64 ID=63734 DF PROTO=TCP SPT=49834 DPT=6443 WINDOW=64860 RES=0x00 SYN URGP=0 
[  214.793830] refused connection: IN=cni0 OUT= PHYSIN=veth7cd761a4 MAC=92:88:4b:06:da:71:86:c5:f6:25:13:62:08:00 SRC=10.42.0.2 DST=10.0.2.15 LEN=60 TOS=0x00 PREC=0x00 TTL=64 ID=37132 DF PROTO=TCP SPT=49822 DPT=6443 WINDOW=64860 RES=0x00 SYN URGP=0 
[  214.841460] refused connection: IN=cni0 OUT= PHYSIN=veth7cd761a4 MAC=92:88:4b:06:da:71:86:c5:f6:25:13:62:08:00 SRC=10.42.0.2 DST=10.0.2.15 LEN=60 TOS=0x00 PREC=0x00 TTL=64 ID=35749 DF PROTO=TCP SPT=51032 DPT=6443 WINDOW=64860 RES=0x00 SYN URGP=0 
[  215.433812] refused connection: IN=cni0 OUT= PHYSIN=veth7cd761a4 MAC=92:88:4b:06:da:71:86:c5:f6:25:13:62:08:00 SRC=10.42.0.2 DST=10.0.2.15 LEN=60 TOS=0x00 PREC=0x00 TTL=64 ID=63735 DF PROTO=TCP SPT=49834 DPT=6443 WINDOW=64860 RES=0x00 SYN URGP=0 
[  215.817937] refused connection: IN=cni0 OUT= PHYSIN=veth7cd761a4 MAC=92:88:4b:06:da:71:86:c5:f6:25:13:62:08:00 SRC=10.42.0.2 DST=10.0.2.15 LEN=60 TOS=0x00 PREC=0x00 TTL=64 ID=37133 DF PROTO=TCP SPT=49822 DPT=6443 WINDOW=64860 RES=0x00 SYN URGP=0 
[  215.882774] refused connection: IN=cni0 OUT= PHYSIN=veth7cd761a4 MAC=92:88:4b:06:da:71:86:c5:f6:25:13:62:08:00 SRC=10.42.0.2 DST=10.0.2.15 LEN=60 TOS=0x00 PREC=0x00 TTL=64 ID=35750 DF PROTO=TCP SPT=51032 DPT=6443 WINDOW=64860 RES=0x00 SYN URGP=0 
[  216.457789] refused connection: IN=cni0 OUT= PHYSIN=veth7cd761a4 MAC=92:88:4b:06:da:71:86:c5:f6:25:13:62:08:00 SRC=10.42.0.2 DST=10.0.2.15 LEN=60 TOS=0x00 PREC=0x00 TTL=64 ID=63736 DF PROTO=TCP SPT=49834 DPT=6443 WINDOW=64860 RES=0x00 SYN URGP=0 
[  216.841784] refused connection: IN=cni0 OUT= PHYSIN=veth7cd761a4 MAC=92:88:4b:06:da:71:86:c5:f6:25:13:62:08:00 SRC=10.42.0.2 DST=10.0.2.15 LEN=60 TOS=0x00 PREC=0x00 TTL=64 ID=37134 DF PROTO=TCP SPT=49822 DPT=6443 WINDOW=64860 RES=0x00 SYN URGP=0 
[  216.905838] refused connection: IN=cni0 OUT= PHYSIN=veth7cd761a4 MAC=92:88:4b:06:da:71:86:c5:f6:25:13:62:08:00 SRC=10.42.0.2 DST=10.0.2.15 LEN=60 TOS=0x00 PREC=0x00 TTL=64 ID=35751 DF PROTO=TCP SPT=51032 DPT=6443 WINDOW=64860 RES=0x00 SYN URGP=0 
[  217.481719] refused connection: IN=cni0 OUT= PHYSIN=veth7cd761a4 MAC=92:88:4b:06:da:71:86:c5:f6:25:13:62:08:00 SRC=10.42.0.2 DST=10.0.2.15 LEN=60 TOS=0x00 PREC=0x00 TTL=64 ID=63737 DF PROTO=TCP SPT=49834 DPT=6443 WINDOW=64860 RES=0x00 SYN URGP=0 
[  217.929828] refused connection: IN=cni0 OUT= PHYSIN=veth7cd761a4 MAC=92:88:4b:06:da:71:86:c5:f6:25:13:62:08:00 SRC=10.42.0.2 DST=10.0.2.15 LEN=60 TOS=0x00 PREC=0x00 TTL=64 ID=35752 DF PROTO=TCP SPT=51032 DPT=6443 WINDOW=64860 RES=0x00 SYN URGP=0 
[  218.889709] refused connection: IN=cni0 OUT= PHYSIN=veth7cd761a4 MAC=92:88:4b:06:da:71:86:c5:f6:25:13:62:08:00 SRC=10.42.0.2 DST=10.0.2.15 LEN=60 TOS=0x00 PREC=0x00 TTL=64 ID=37135 DF PROTO=TCP SPT=49822 DPT=6443 WINDOW=64860 RES=0x00 SYN URGP=0 
[  218.953732] refused connection: IN=cni0 OUT= PHYSIN=veth7cd761a4 MAC=92:88:4b:06:da:71:86:c5:f6:25:13:62:08:00 SRC=10.42.0.2 DST=10.0.2.15 LEN=60 TOS=0x00 PREC=0x00 TTL=64 ID=35753 DF PROTO=TCP SPT=51032 DPT=6443 WINDOW=64860 RES=0x00 SYN URGP=0 
[  219.529807] refused connection: IN=cni0 OUT= PHYSIN=veth7cd761a4 MAC=92:88:4b:06:da:71:86:c5:f6:25:13:62:08:00 SRC=10.42.0.2 DST=10.0.2.15 LEN=60 TOS=0x00 PREC=0x00 TTL=64 ID=63738 DF PROTO=TCP SPT=49834 DPT=6443 WINDOW=64860 RES=0x00 SYN URGP=0 
```
### Additional context

_No response_

### System metadata
```
# nix-shell --extra-experimental-features flakes -p nix-info --run "nix-info -m"
warning: the group 'nixbld' specified in 'build-users-group' does not exist
warning: Nix search path entry '/nix/var/nix/profiles/per-user/root/channels' does not exist, ignoring
warning: the group 'nixbld' specified in 'build-users-group' does not exist
 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.28, NixOS, 25.05 (Warbler), 25.05.20250515.e06158e`
 - multi-user?: `no`
 - sandbox: `yes`
warning: the group 'nixbld' specified in 'build-users-group' does not exist
 - version: `nix-env (Nix) 2.28.3`
 - nixpkgs: `not found`
```
### Notify maintainers

@euank @frederictobiasc @marcusramberg @Mic92 @rorosen @wrmilling @yajo

@johanot @offlinehacker @saschagrunert @srhb

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)

### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aopen+is%3Aissue+label%3A%220.kind%3A+bug%22+-label%3A%226.topic%3A+darwin%22+-label%3A%226.topic%3A+nixos%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/408044
