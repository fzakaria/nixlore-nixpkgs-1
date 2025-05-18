From: "yellowhat" <yellowhat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: k3s: failed to prepare subPath
Date: Sun, 18 May 2025 07:07:15 +0000
Message-ID: <408044.c2888819184@nixpkgs.nixlore.dev>
In-Reply-To: <408044@nixpkgs.nixlore.dev>
References: <408044@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/408044#issuecomment-2888819184
X-GitHub-Login: yellowhat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes, I am able to reproduce the issue with:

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

            # k8s -------------------------------------------------------------
            environment.systemPackages = with nixpkgs.legacyPackages.x86_64-linux; [
              kubectl
            ];

            networking.extraHosts = "10.0.0.15 nixos";

            services.kubernetes = {
              roles = ["master"];
              masterAddress = "nixos";
              apiserverAddress = "https://nixos:6443";
            };
            # k8s -------------------------------------------------------------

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

```bash
export KUBECONFIG=/etc/kubernetes/cluster-admin.kubeconfig 
kubectl taint nodes nixos node-role.kubernetes.io/master=true:NoSchedule-
kubectl taint nodes nixos unschedulable=true:NoSchedule-
kubectl apply -f pod.yaml
```

```
$ kubectl describe pod pod
  Type     Reason            Age                  From               Message
  ----     ------            ----                 ----               -------
  Warning  FailedScheduling  4m17s                default-scheduler  0/1 nodes are available: 1 node(s) had untolerated taint {node-role.kubernetes.io/master: true}. preemption: 0/1 nodes are available: 1 Preemption is not helpful for scheduling.
  Normal   Scheduled         2m19s                default-scheduler  Successfully assigned default/pod to nixos
  Normal   Pulled            2m15s                kubelet            Successfully pulled image "public.ecr.aws/nginx/nginx:latest" in 4.222s (4.222s including waiting). Image size: 73306371 bytes.
  Normal   Pulled            2m14s                kubelet            Successfully pulled image "public.ecr.aws/nginx/nginx:latest" in 690ms (690ms including waiting). Image size: 73306371 bytes.
  Normal   Pulled            118s                 kubelet            Successfully pulled image "public.ecr.aws/nginx/nginx:latest" in 691ms (691ms including waiting). Image size: 73306371 bytes.
  Normal   Pulled            104s                 kubelet            Successfully pulled image "public.ecr.aws/nginx/nginx:latest" in 689ms (689ms including waiting). Image size: 73306371 bytes.
  Normal   Pulled            90s                  kubelet            Successfully pulled image "public.ecr.aws/nginx/nginx:latest" in 638ms (638ms including waiting). Image size: 73306371 bytes.
  Normal   Pulled            61s                  kubelet            Successfully pulled image "public.ecr.aws/nginx/nginx:latest" in 700ms (700ms including waiting). Image size: 73306371 bytes.
  Normal   Pulled            48s (x2 over 75s)    kubelet            Successfully pulled image "public.ecr.aws/nginx/nginx:latest" in 698ms (698ms including waiting). Image size: 73306371 bytes.
  Normal   Pulled            33s                  kubelet            Successfully pulled image "public.ecr.aws/nginx/nginx:latest" in 722ms (722ms including waiting). Image size: 73306371 bytes.
  Normal   Pulled            20s                  kubelet            Successfully pulled image "public.ecr.aws/nginx/nginx:latest" in 699ms (699ms including waiting). Image size: 73306371 bytes.
  Normal   Pulling           6s (x11 over 2m19s)  kubelet            Pulling image "public.ecr.aws/nginx/nginx:latest"
  Warning  Failed            5s (x11 over 2m15s)  kubelet            Error: failed to prepare subPath for volumeMount "shared" of container "nginx"
  Normal   Pulled            5s                   kubelet            (combined from similar events): Successfully pulled image "public.ecr.aws/nginx/nginx:latest" in 721ms (721ms including waiting). Image size: 73306371 bytes.
```
