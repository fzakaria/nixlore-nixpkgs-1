From: "mcmah309" <mcmah309@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Ollama CLI Can Access Files But API Endpoint Cannot
Date: Thu, 12 Dec 2024 04:17:40 +0000
Message-ID: <364455@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/364455
X-GitHub-Login: mcmah309
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Describe the bug

The create endpoint seems broken. The cli seems to work fine though.
```console
henry@nixos:~/work/my_packages/rust/olinker (master)$ curl http://localhost:11434/api/create -d '{
  "model": "mario",
  "path": "/tmp/Modelfile"
}'
{"error":"error reading modelfile: open /tmp/Modelfile: no such file or directory"}
henry@nixos:~/work/my_packages/rust/olinker (master)$ l /tmp/Modelfile
-rw-rw-rw- 1 henry users 66 Dec 11 23:42 /tmp/Modelfile
henry@nixos:~/work/my_packages/rust/olinker (master)$ cat /tmp/Modelfile
FROM llama3.2:latest
SYSTEM You are a pirate. Talk like a pirate.
henry@nixos:~/work/my_packages/rust/olinker (master)$ ollama create mario -f /tmp/Modelfile
transferring model data 
using existing layer sha256:dde5aa3fc5ffc17176b5e8bdc82f587b24b2678c6c66101bf7da77af9f7ccdff 
using existing layer sha256:966de95ca8a62200913e3f8bfbf84c8494536f1b94b49166851e76644e966396 
using existing layer sha256:fcc5a6bec9daf9b561a68827b67ab6088e1dba9d1fa2a50d7bbcc8384e0a265d 
using existing layer sha256:a70ff7e570d97baaf4e62ac6e6ad9975e04caa6d900d3742d37698494479e0cd 
creating new layer sha256:f46dc188082a32395fbc945d945848751b7277dd07fbc4f8e05b01e21390c4b3 
using existing layer sha256:56bb8bd477a519ffa694fc449c2413c6f0e1d3b1c88fa7e3c9d88d3ae49d4dcb 
creating new layer sha256:2209cd0c52697efc6274ab77fbb070cec2d3318e506849a42d691415e5e53a41 
writing manifest 
success 
```
The behavior seems like there is some sort of configuration that prevents reading `/tmp` through the api endpoint, since it does not seem to be effecting elsewhere?
```console
henry@nixos:~/work/my_packages/rust/olinker (master)$ sudo cp /tmp/Modelfile /var/lib/ollama/models/
henry@nixos:~/work/my_packages/rust/olinker (master)$ curl http://localhost:11434/api/create -d '{
  "model": "mario",
  "path": "/var/lib/ollama/models/Modelfile"
}'
{"status":"using existing layer sha256:dde5aa3fc5ffc17176b5e8bdc82f587b24b2678c6c66101bf7da77af9f7ccdff"}
{"status":"using existing layer sha256:966de95ca8a62200913e3f8bfbf84c8494536f1b94b49166851e76644e966396"}
{"status":"using existing layer sha256:fcc5a6bec9daf9b561a68827b67ab6088e1dba9d1fa2a50d7bbcc8384e0a265d"}
{"status":"using existing layer sha256:a70ff7e570d97baaf4e62ac6e6ad9975e04caa6d900d3742d37698494479e0cd"}
{"status":"using existing layer sha256:f46dc188082a32395fbc945d945848751b7277dd07fbc4f8e05b01e21390c4b3"}
{"status":"using existing layer sha256:56bb8bd477a519ffa694fc449c2413c6f0e1d3b1c88fa7e3c9d88d3ae49d4dcb"}
{"status":"using existing layer sha256:2209cd0c52697efc6274ab77fbb070cec2d3318e506849a42d691415e5e53a41"}
{"status":"writing manifest"}
{"status":"success"}
henry@nixos:~/work/my_packages/rust/olinker (master)$ sudo mv /var/lib/ollama/models/Modelfile /var/lib/ollama/Modelfile
henry@nixos:~/work/my_packages/rust/olinker (master)$ curl http://localhost:11434/api/create -d '{
  "model": "mario",
  "path": "/var/lib/ollama/Modelfile"
}'
{"status":"using existing layer sha256:dde5aa3fc5ffc17176b5e8bdc82f587b24b2678c6c66101bf7da77af9f7ccdff"}
{"status":"using existing layer sha256:966de95ca8a62200913e3f8bfbf84c8494536f1b94b49166851e76644e966396"}
{"status":"using existing layer sha256:fcc5a6bec9daf9b561a68827b67ab6088e1dba9d1fa2a50d7bbcc8384e0a265d"}
{"status":"using existing layer sha256:a70ff7e570d97baaf4e62ac6e6ad9975e04caa6d900d3742d37698494479e0cd"}
{"status":"using existing layer sha256:f46dc188082a32395fbc945d945848751b7277dd07fbc4f8e05b01e21390c4b3"}
{"status":"using existing layer sha256:56bb8bd477a519ffa694fc449c2413c6f0e1d3b1c88fa7e3c9d88d3ae49d4dcb"}
{"status":"using existing layer sha256:2209cd0c52697efc6274ab77fbb070cec2d3318e506849a42d691415e5e53a41"}
{"status":"writing manifest"}
{"status":"success"}
henry@nixos:~/work/my_packages/rust/olinker (master)$ sudo mv /var/lib/ollama/Modelfile /var/lib/Modelfile
henry@nixos:~/work/my_packages/rust/olinker (master)$ curl http://localhost:11434/api/create -d '{
  "model": "mario",
  "path": "/var/lib/Modelfile"
}'
{"status":"using existing layer sha256:dde5aa3fc5ffc17176b5e8bdc82f587b24b2678c6c66101bf7da77af9f7ccdff"}
{"status":"using existing layer sha256:966de95ca8a62200913e3f8bfbf84c8494536f1b94b49166851e76644e966396"}
{"status":"using existing layer sha256:fcc5a6bec9daf9b561a68827b67ab6088e1dba9d1fa2a50d7bbcc8384e0a265d"}
{"status":"using existing layer sha256:a70ff7e570d97baaf4e62ac6e6ad9975e04caa6d900d3742d37698494479e0cd"}
{"status":"using existing layer sha256:f46dc188082a32395fbc945d945848751b7277dd07fbc4f8e05b01e21390c4b3"}
{"status":"using existing layer sha256:56bb8bd477a519ffa694fc449c2413c6f0e1d3b1c88fa7e3c9d88d3ae49d4dcb"}
{"status":"using existing layer sha256:2209cd0c52697efc6274ab77fbb070cec2d3318e506849a42d691415e5e53a41"}
{"status":"writing manifest"}
{"status":"success"}
henry@nixos:~/work/my_packages/rust/olinker (master)$ sudo mv /var/lib/Modelfile /var/Modelfile
henry@nixos:~/work/my_packages/rust/olinker (master)$ curl http://localhost:11434/api/create -d '{
  "model": "mario",
  "path": "/var/Modelfile"
}'
{"status":"using existing layer sha256:dde5aa3fc5ffc17176b5e8bdc82f587b24b2678c6c66101bf7da77af9f7ccdff"}
{"status":"using existing layer sha256:966de95ca8a62200913e3f8bfbf84c8494536f1b94b49166851e76644e966396"}
{"status":"using existing layer sha256:fcc5a6bec9daf9b561a68827b67ab6088e1dba9d1fa2a50d7bbcc8384e0a265d"}
{"status":"using existing layer sha256:a70ff7e570d97baaf4e62ac6e6ad9975e04caa6d900d3742d37698494479e0cd"}
{"status":"using existing layer sha256:f46dc188082a32395fbc945d945848751b7277dd07fbc4f8e05b01e21390c4b3"}
{"status":"using existing layer sha256:56bb8bd477a519ffa694fc449c2413c6f0e1d3b1c88fa7e3c9d88d3ae49d4dcb"}
{"status":"using existing layer sha256:2209cd0c52697efc6274ab77fbb070cec2d3318e506849a42d691415e5e53a41"}
{"status":"writing manifest"}
{"status":"success"}
henry@nixos:~/work/my_packages/rust/olinker (master)$ sudo mv /var/Modelfile /Modelfile
henry@nixos:~/work/my_packages/rust/olinker (master)$ curl http://localhost:11434/api/create -d '{
  "model": "mario",
  "path": "/Modelfile"
}'
{"status":"using existing layer sha256:dde5aa3fc5ffc17176b5e8bdc82f587b24b2678c6c66101bf7da77af9f7ccdff"}
{"status":"using existing layer sha256:966de95ca8a62200913e3f8bfbf84c8494536f1b94b49166851e76644e966396"}
{"status":"using existing layer sha256:fcc5a6bec9daf9b561a68827b67ab6088e1dba9d1fa2a50d7bbcc8384e0a265d"}
{"status":"using existing layer sha256:a70ff7e570d97baaf4e62ac6e6ad9975e04caa6d900d3742d37698494479e0cd"}
{"status":"using existing layer sha256:f46dc188082a32395fbc945d945848751b7277dd07fbc4f8e05b01e21390c4b3"}
{"status":"using existing layer sha256:56bb8bd477a519ffa694fc449c2413c6f0e1d3b1c88fa7e3c9d88d3ae49d4dcb"}
{"status":"using existing layer sha256:2209cd0c52697efc6274ab77fbb070cec2d3318e506849a42d691415e5e53a41"}
{"status":"writing manifest"}
{"status":"success"}
henry@nixos:~/work/my_packages/rust/olinker (master)$ sudo mv /Modelfile /tmp/
henry@nixos:~/work/my_packages/rust/olinker (master)$ curl http://localhost:11434/api/create -d '{
  "model": "mario",
  "path": "/tmp/Modelfile"
}'
{"error":"error reading modelfile: open /tmp/Modelfile: no such file or directory"}
```

## Expected behavior

Api endpoint is able to read local files, or at least configurable to be able to.

## Additional Context

related issue: https://github.com/ollama/ollama/issues/8056

source: https://github.com/NixOS/nixpkgs/blob/nixos-unstable/nixos/modules/services/misc/ollama.nix

nixos config
```nix
services.ollama = {
      enable = true;
      acceleration = "cuda";
    };
```

## Metadata

```console
henry@nixos:~/work/my_packages/rust/olinker (master)$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.6.63, NixOS, 24.11 (Vicuna), 24.11.20241210.a0f3e10`
 - multi-user?: `yes`
 - sandbox: `relaxed`
 - version: `nix-env (Nix) 2.24.10`
 - channels(henry): `"nixos-23.05"`
 - channels(root): `"nixos-24.05"`
 - nixpkgs: `/home/henry/.nix-defexpr/channels/nixpkgs`
 ```

## Notify maintainers

@abysssol 
@onny 

---

Note for maintainers: Please tag this issue in your PR.

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/364455
