From: "RobbieBuxton" <RobbieBuxton@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dlib: use cuda and blas properly
Date: Wed, 17 Jan 2024 20:52:38 +0000
Message-ID: <279927.c1896668879@nixpkgs.nixlore.dev>
In-Reply-To: <279927@nixpkgs.nixlore.dev>
References: <279927@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/279927#issuecomment-1896668879
X-GitHub-Login: RobbieBuxton
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

still broken for ```python311Packages.face-recognition``` but should be working for ```openturns``` now, the patch seems broken at least with nix, there was some very strange behavior where for example it wouldn't be able find cublas_v2.h even though it was looking in the correct place
```
Unable to find cublas_v2.h in either "/nix/store/i2bxh58nwq37qik00dpji6g6plf91khg-libcusolver-11.4.1.48/include;/nix/store/x6m8r8624npgx63r4fkgzd1xfzxnxsnx-libcurand-10.3.0.86/include;/nix/store/23y28zvyr5dp9zfvqa2zi5nayrrrins9-libcublas-11.11.3.6/include;/nix/store/6xbwsr4z38idr6c0kv62rjy8fdjxjz4y-cuda_cudart-11.8.89/include;/nix/store/rzmh6kycxiimqpbbzwwwrd1gvwiq7qm7-cuda_nvcc-11.8.89-dev/include;/nix/store/m2hf9m9y14aaj4hmx8s5731pf3p2h1k4-cudnn-8.9.7.29/include;/nix/store/inx3laxlhl3ji57g6fbd7l5bx1kzh3v6-cuda_nvcc-11.8.89/include" or "/nix/math_libs/include"
```
and path definitely had the header file it wanted
```
[robbieb@nixos:~/Random/dlib-nixpkgs-test]$ ls /nix/store/23y28zvyr5dp9zfvqa2zi5nayrrrins9-libcublas-11.11.3.6/include
cublas_api.h  cublas.h  cublasLt.h  cublas_v2.h  cublasXt.h  nvblas.h
```
face-recogniser is failing with this error
```
python3.11-face-recognition> face_recognition/api.py:26: in <module>
python3.11-face-recognition>     cnn_face_detector = dlib.cnn_face_detection_model_v1(cnn_face_detection_model)
python3.11-face-recognition> E   RuntimeError: Error while calling cudaGetDevice(&the_device_id) in file /build/source/dlib/cuda/gpu_data.cpp:204. code: 35, reason: CUDA driver version is insufficient for CUDA runtime version
```
I wonder if it's somehow inheriting a different cuda dependency from somewhere else because when I run the same c++ cuda call in my testing [flake](https://github.com/RobbieBuxton/dlib-nixpkgs-test) it's fine?

I'll have a proper investigation tomorrow.
Edit: broke it with a bad commit will fix tomorrow
Edit: This issue is weird builds fine locally in my flake but not when I run the review tests, will have a proper look on the weekend
