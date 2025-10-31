From: "nagisa" <nagisa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] onnxruntime: Add support for openvino execution provider
Date: Fri, 31 Oct 2025 23:45:15 +0000
Message-ID: <380543.c3475243555@nixpkgs.nixlore.dev>
In-Reply-To: <380543@nixpkgs.nixlore.dev>
References: <380543@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/380543#issuecomment-3475243555
X-GitHub-Login: nagisa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Having reviewed the code in immich, I believe tests/code are simply broken (i.e. we could ignore them?)

When OpenVINO backend is available (even if not used) the code defaults to batch size of 1 no matter what:

https://github.com/immich-app/immich/blob/7bdf0f6c50fd7a8e637163ed4116a994aff457f7/machine-learning/immich_ml/models/facial_recognition/recognition.py#L89-L92

so the test asserts that are failing
```
>       assert face_recognizer.batch_size is None
E       assert 1 is None
E        +  where 1 = <immich_ml.models.facial_recognition.recognition.FaceRecognizer object at 0x7ffccb17fb10>.batch_size
```
cannot possibly pass in openvino-available configurations?
