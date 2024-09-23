From: "euank" <euank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixosTests.k3s.{single-node,multi-node}: enable check-config for aarch64
Date: Mon, 23 Sep 2024 10:29:23 +0000
Message-ID: <343296.c2367813385@nixpkgs.nixlore.dev>
In-Reply-To: <343296@nixpkgs.nixlore.dev>
References: <343296@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/343296#issuecomment-2367813385
X-GitHub-Login: euank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks like it got past check-config on aarch64 just fine, nice!

It's failing with a different error:
```
agent # [ 1193.513817] k3s[793]: E0923 09:28:49.589402     793 kuberuntime_manager.go:1272] "Unhandled Error" err="container &Container{Name:test,Image:test.local/pause:local,Command:[socat TCP4-LISTEN:8000,fork EXEC:echo server],Args:[],WorkingDir:,Ports:[]ContainerPort{},Env:[]EnvVar{},Resources:ResourceRequirements{Limits:ResourceList{memory: {{20971520 0} {<nil>} 20Mi BinarySI},},Requests:ResourceList{memory: {{20971520 0} {<nil>} 20Mi BinarySI},},Claims:[]ResourceClaim{},},VolumeMounts:[]VolumeMount{VolumeMount{Name:kube-api-access-6bnql,ReadOnly:true,MountPath:/var/run/secrets/kubernetes.io/serviceaccount,SubPath:,MountPropagation:nil,SubPathExpr:,RecursiveReadOnly:nil,},},LivenessProbe:nil,ReadinessProbe:nil,Lifecycle:nil,TerminationMessagePath:/dev/termination-log,ImagePullPolicy:Never,SecurityContext:nil,Stdin:false,StdinOnce:false,TTY:false,EnvFrom:[]EnvFromSource{},TerminationMessagePolicy:File,VolumeDevices:[]VolumeDevice{},StartupProbe:nil,ResizePolicy:[]ContainerResizePolicy{},RestartPolicy:nil,} start failed in pod test-nnnqf_default(eb0c063a-fd84-47d0-8cbf-f369882083fc): CreateContainerConfigError: services have not yet been read at least once, cannot construct envvars"
```
I think that means this PR's correct, and there's another issue or flake in there.
Let's see if it reproduces just running one of them..

@ofborg test k3s.single-node.k3s_1_28
