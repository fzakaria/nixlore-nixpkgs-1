From: "jansol" <jansol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] python312Packages.pyopencl: doCheck with pocl
Date: Tue, 15 Apr 2025 17:00:46 +0000
Message-ID: <398653.c2806878270@nixpkgs.nixlore.dev>
In-Reply-To: <398653@nixpkgs.nixlore.dev>
References: <398653@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/398653#issuecomment-2806878270
X-GitHub-Login: jansol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Not worry, pocl is the nativeCheckInputs of pyopencl, you will not have pocl in your python-venv unless you explicitly declare pocl.

Right, but if I do explicitly add pocl in my derivation (e.g. in order to always have a fallback on machines with no OpenCL runtime installed) it will override OCL_ICD_VENDORS in develop shells? If it was additive with existing vendor dirs it would be fine for development, but not so great for tests. And neither the khronos ICD loader nor ocl-icd seems to support multiple vendor dirs, so that would have to be done by creating a custom vendor dir and symlinking all the .icd files there...

In that light I'd say it's better to explicitly scope the script to nix checks only.
