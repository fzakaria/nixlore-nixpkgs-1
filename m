From: "bornav" <bornav@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: k3s: GPU Passthrough for Nvidia / AMD / Intel
Date: Fri, 29 Aug 2025 12:20:11 +0000
Message-ID: <288037.c3236852855@nixpkgs.nixlore.dev>
In-Reply-To: <288037@nixpkgs.nixlore.dev>
References: <288037@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/288037#issuecomment-3236852855
X-GitHub-Login: bornav
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> [@bornav](https://github.com/bornav) didn't come to that point where i need multiple pods.
> 
> But you do that then with a patched runtime? or with CDI approach? If CDI approach, can you share complete pod/deployment example?
```

---
apiVersion: kustomize.config.k8s.io/v1beta1
kind: Kustomization
resources:
helmCharts:
- name: nvidia-device-plugin
  repo: https://nvidia.github.io/k8s-device-plugin
  version: 0.17.3
  releaseName: nvdp
  namespace: nvidia-device-plugin
  includeCRDs: true
  valuesInline:
    runtimeClassName: nvidia
---
apiVersion: node.k8s.io/v1
handler: nvidia
kind: RuntimeClass
metadata:
  name: nvidia
  labels:
    app.kubernetes.io/component: gpu-operator
---
apiVersion: apps/v1
kind: Deployment
metadata:
  name: gpu-test
  labels:
    app: gpu-test
spec:
  replicas: 1
  strategy:
    type: Recreate
  selector:
    matchLabels:
      app: gpu-test
  template:
    metadata:
      labels:
        app: gpu-test
    spec:
      restartPolicy: Always
      runtimeClassName: nvidia
      containers:
      - name: gpu-test
        image: nvidia/cuda:12.6.3-base-ubuntu22.04
        command: ["nvidia-smi"]
        env:
          - name: NVIDIA_VISIBLE_DEVICES
            value: all
          - name: NVIDIA_DRIVER_CAPABILITIES
            value: all
```
