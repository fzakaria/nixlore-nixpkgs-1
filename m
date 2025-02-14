From: "Pleune" <Pleune@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] onnxruntime cuda support fix dlopen path
Date: Fri, 14 Feb 2025 02:51:30 +0000
Message-ID: <357656.c2658147078@nixpkgs.nixlore.dev>
In-Reply-To: <357656@nixpkgs.nixlore.dev>
References: <357656@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/357656#issuecomment-2658147078
X-GitHub-Login: Pleune
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@ck3d @puffnfresh I'm wondering if you could look this over. Most users would probably run into this trying to directly use onnxruntime from python. A warning is immediately obvious:

```python
Python 3.12.8 (main, Dec  3 2024, 18:42:41) [GCC 14.2.1 20241116] on linux
Type "help", "copyright", "credits" or "license" for more information.
>>> import onnxruntime
2025-02-14 02:46:17.959245818 [W:onnxruntime:Default, onnxruntime_pybind_state.cc:2158 CreateInferencePybindStateModule] Init provider bridge failed.
>>>
```
This impacts onnxruntime functionality with cuda.
