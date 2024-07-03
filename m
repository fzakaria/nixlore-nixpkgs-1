From: "cfhammill" <cfhammill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: python311Packages.cupy
Date: Wed, 03 Jul 2024 19:45:32 +0000
Message-ID: <324351.c2207081768@nixpkgs.nixlore.dev>
In-Reply-To: <324351@nixpkgs.nixlore.dev>
References: <324351@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/324351#issuecomment-2207081768
X-GitHub-Login: cfhammill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

They're pretty much all the same, but with different specific variables not in scope.

```
cupy_backends/cuda/libs/cutensor.cpp:7219:79: error: ‘cutensorPlan_t’ was not declared in this scope; did you mean ‘cutensorAlgo_t’?                                                                               7219 |         __pyx_v_status = cutensorReduce(((cutensorHandle_t)__pyx_v_handle), ((cutensorPlan_t)__pyx_v_plan), ((void *)__pyx_v_alpha), ((void *)__pyx_v_A), ((void *)__pyx_v_beta), ((void *)__pyx_v_C), ((void *)__pyx_v_D), ((void *)__pyx_v_workspace), __pyx_v_workspaceSize, ((cudaStream_t)__pyx_v_stream));
      |                                                                               ^~~~~~~~~~~~~~                                                                                                                    |                                                                               cutensorAlgo_t                                                                                                              cupy_backends/cuda/libs/cutensor.cpp:7219:94: error: expected ‘)’ before ‘__pyx_v_plan’                                                                                                                            7219 |         __pyx_v_status = cutensorReduce(((cutensorHandle_t)__pyx_v_handle), ((cutensorPlan_t)__pyx_v_plan), ((void *)__pyx_v_alpha), ((void *)__pyx_v_A), ((void *)__pyx_v_beta), ((void *)__pyx_v_C), ((void *)__pyx_v_D), ((void *)__pyx_v_workspace), __pyx_v_workspaceSize, ((cudaStream_t)__pyx_v_stream));
      |                                                                             ~                ^~~~~~~~~~~~                                                                                                       |                                                                                              )                                                                                                            cupy_backends/cuda/libs/cutensor.cpp: In function ‘PyObject* __pyx_f_13cupy_backends_4cuda_4libs_8cutensor_destroyOperationDescriptor(intptr_t, int)’:                                                            cupy_backends/cuda/libs/cutensor.cpp:7482:63: error: ‘cutensorOperationDescriptor_t’ was not declared in this scope; did you mean ‘cutensorContractionDescriptor_t’?
 7482 |         __pyx_v_status = cutensorDestroyOperationDescriptor(((cutensorOperationDescriptor_t)__pyx_v_desc));                                                                                                     |                                                               ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~                                                                                                                     |                                                               cutensorContractionDescriptor_t                                                                                                             cupy_backends/cuda/libs/cutensor.cpp:7482:93: error: expected ‘)’ before ‘__pyx_v_desc’                                                                                                                            7482 |         __pyx_v_status = cutensorDestroyOperationDescriptor(((cutensorOperationDescriptor_t)__pyx_v_desc));                                                                                                     |                                                             ~                               ^~~~~~~~~~~~                                                                                                        |                                                                                             )            
```

my guess is the cutensor version isn't high enough.
