From: "dakshjotwani" <dakshjotwani@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/prometheus: add nvidia-gpu exporter
Date: Mon, 16 Dec 2024 07:27:27 +0000
Message-ID: <365522.c2544795806@nixpkgs.nixlore.dev>
In-Reply-To: <365522@nixpkgs.nixlore.dev>
References: <365522@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/365522#issuecomment-2544795806
X-GitHub-Login: dakshjotwani
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

systemctl shows the service is enabled and running (no errors in interacting with `nvidia-smi`):
```
$ systemctl status prometheus-nvidia-gpu-exporter.service 
● prometheus-nvidia-gpu-exporter.service
     Loaded: loaded (/etc/systemd/system/prometheus-nvidia-gpu-exporter.service; enabled; preset: ignored)
     Active: active (running) since Sun 2024-12-15 23:01:22 PST; 20min ago
 Invocation: b2a9b89e103c44fb86d983ad79c6397f
   Main PID: 414028 (nvidia_gpu_expo)
         IP: 17K in, 84.7K out
         IO: 0B read, 0B written
      Tasks: 13 (limit: 74118)
     Memory: 9.3M (peak: 23M)
        CPU: 2.152s
     CGroup: /system.slice/prometheus-nvidia-gpu-exporter.service
             └─414028 /nix/store/z0iccngfv21fw1wdfvnlj3hs3l1041pn-prometheus-nvidia-gpu-exporter-1.2.1/bin/nvidia_gpu_exporter --web.listen-address 0.0.0.0:9835 --nvidia-smi-command /nix/store/iqnayic73knwhmjip2vqcgf1q38zhc3p-nvid>

Dec 15 23:01:22 nixos systemd[1]: Started prometheus-nvidia-gpu-exporter.service.
Dec 15 23:01:22 nixos nvidia_gpu_exporter[414028]: ts=2024-12-16T07:01:22.963Z caller=tls_config.go:313 level=info msg="Listening on" address=[::]:9835
Dec 15 23:01:22 nixos nvidia_gpu_exporter[414028]: ts=2024-12-16T07:01:22.963Z caller=tls_config.go:316 level=info msg="TLS is disabled." http2=false address=[::]:9835
```

e2e test to confirm service is able to host metrics (grepped for brevity):
```
$ curl --silent http://localhost:9835/metrics | grep nvidia_smi_driver_version
# HELP nvidia_smi_driver_version driver_version
# TYPE nvidia_smi_driver_version gauge
nvidia_smi_driver_version{uuid="17bb43be-85d1-4b18-66a7-c7fe5bfc8105"} 565.77
```
