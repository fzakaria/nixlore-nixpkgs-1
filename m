From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] onnxruntime: Add support for openvino execution provider
Date: Fri, 28 Feb 2025 05:26:01 +0000
Message-ID: <380543.c2689756460@nixpkgs.nixlore.dev>
In-Reply-To: <380543@nixpkgs.nixlore.dev>
References: <380543@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/380543#issuecomment-2689756460
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

My current reproducer to show this is not yet working is `immich-machine-learning`, which fails tests that iterates over available execution providers in onnxruntime.

```python
    @property
    def _providers_default(self) -> list[str]:
        available_providers = set(ort.get_available_providers())
        log.debug(f"Available ORT providers: {available_providers}")
        if (openvino := "OpenVINOExecutionProvider") in available_providers:
>           device_ids: list[str] = ort.capi._pybind_state.get_available_openvino_device_ids()
E           RuntimeError: /build/source/onnxruntime/core/session/provider_bridge_ort.cc:1539 onnxruntime::Provider& onnxruntime::ProviderLibrary::Get() [ONNXRuntimeError] : 1 : FAIL : Failed to load library /nix/store/0d0l820v8vnw7kf959xr6bvpvyg21r2b-onnxruntime-1.20.2/lib/libonnxruntime_providers_openvino.so with error: /nix/store/0d0l820v8vnw7kf959xr6bvpvyg21r2b-onnxruntime-1.20.2/lib/libonnxruntime_providers_openvino.so: undefined symbol: _ZN9OrtDevice3NPUE
```

Clearer:

> /nix/store/0d0l820v8vnw7kf959xr6bvpvyg21r2b-onnxruntime-1.20.2/lib/libonnxruntime_providers_openvino.so: undefined symbol: _ZN9OrtDevice3NPUE

The symbol points to `OrtDevice::NPU`, which originates here https://sourcegraph.com/github.com/microsoft/onnxruntime/-/blob/include/onnxruntime/core/framework/ortdevice.h?L19, but which for some reason isn't found.

I'm super out of my depth here.
