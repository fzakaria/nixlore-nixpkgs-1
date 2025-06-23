From: "theoparis" <theoparis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: llama-cpp (with vulkanSupport = true)
Date: Mon, 23 Jun 2025 01:03:47 +0000
Message-ID: <409284.c2994608266@nixpkgs.nixlore.dev>
In-Reply-To: <409284@nixpkgs.nixlore.dev>
References: <409284@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/409284#issuecomment-2994608266
X-GitHub-Login: theoparis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I tried updating nixpkgs to see if the latest commit with a merged PR solved it, but I ran into this:
```
error: Cannot build '/nix/store/l7q2dhq28qxdj5ccn3qa0rmvcd64gcym-llama-cpp-5702.drv'.
       Reason: builder failed with exit code 1.
       Output paths:
         /nix/store/cwhl7ha22pi4cj6bskj9dlgagamq6gai-llama-cpp-5702
       Last 25 log lines:
       >       |                                                                                                                         ^~~~~~
       > /build/source/ggml/src/ggml-vulkan/ggml-vulkan.cpp:2110:48: error: 'matmul_id_bf16_aligned_cm2_len' was not declared in this scope; did you mean 'matmul_id_f16_aligned_cm2_len'?
       >  2110 |             CREATE_MM(pipeline_matmul_id_bf16, matmul_id_bf16, , wg_denoms, warptile, vk_mat_mat_id_push_constants, 4)
       >       |                                                ^~~~~~~~~~~~~~
       > /build/source/ggml/src/ggml-vulkan/ggml-vulkan.cpp:2072:101: note: in definition of macro 'CREATE_MM'
       >  2072 |         ggml_vk_create_pipeline(device, device-> PIPELINE_NAME ->a_l, #NAMELC #F16ACC "_aligned_l", NAMELC ## _aligned ## F16ACC ## _cm2_len, NAMELC ## _aligned ## F16ACC ## _cm2_data, "main", PARAMCOUNT, sizeof(PUSHCONST), l_ ## WG_DENOMS, l_ ## WARPTILE, l_align);   \
       >       |                                                                                                     ^~~~~~
       > /build/source/ggml/src/ggml-vulkan/ggml-vulkan.cpp:2110:48: error: 'matmul_id_bf16_aligned_cm2_data' was not declared in this scope; did you mean 'matmul_id_f16_aligned_cm2_data'?
       >  2110 |             CREATE_MM(pipeline_matmul_id_bf16, matmul_id_bf16, , wg_denoms, warptile, vk_mat_mat_id_push_constants, 4)
       >       |                                                ^~~~~~~~~~~~~~
       > /build/source/ggml/src/ggml-vulkan/ggml-vulkan.cpp:2072:143: note: in definition of macro 'CREATE_MM'
       >  2072 |         ggml_vk_create_pipeline(device, device-> PIPELINE_NAME ->a_l, #NAMELC #F16ACC "_aligned_l", NAMELC ## _aligned ## F16ACC ## _cm2_len, NAMELC ## _aligned ## F16ACC ## _cm2_data, "main", PARAMCOUNT, sizeof(PUSHCONST), l_ ## WG_DENOMS, l_ ## WARPTILE, l_align);   \
       >       |                                                                                                     
```
