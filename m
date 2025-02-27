From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] onnxruntime: Add support for openvino execution provider
Date: Thu, 27 Feb 2025 01:13:10 +0000
Message-ID: <380543.c2686560302@nixpkgs.nixlore.dev>
In-Reply-To: <380543@nixpkgs.nixlore.dev>
References: <380543@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/380543#issuecomment-2686560302
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Seems to break immich-machine-learning

```
RuntimeError: /build/source/onnxruntime/core/session/provider_bridge_ort.cc:1539 onnxruntime::Provider& onnxruntime::ProviderLibrary::Get() [ONNXRuntimeError] : 1 : FAIL : Failed to load library /nix/store/liwiyy5qmdsxdy52yzbc9aap34ijsfij-onnxruntime-1.20.2/lib/libonnxruntime_providers_openvino.so with error: libopenvino_onnx_frontend.so.2500: cannot open shared object file: No such file or directory
```

Edit: Fixed by symlinking the openvino libraries next to the onnxruntime libraries. This feels like a hack, but I'm not sure what the proper fix is.
