From: "abysssol" <abysssol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Ollama fails to detect amd gpu
Date: Wed, 01 May 2024 15:13:48 +0000
Message-ID: <308206.c2088613659@nixpkgs.nixlore.dev>
In-Reply-To: <308206@nixpkgs.nixlore.dev>
References: <308206@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/308206#issuecomment-2088613659
X-GitHub-Login: abysssol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@surfaceflinger It appears that the 7800xt isn't yet officially supported by rocm, so support may be inconsistent between rocm versions. According to [this comment](https://github.com/ROCm/ROCm/discussions/2599#discussioncomment-8005159), setting `HSA_OVERRIDE_GFX_VERSION=11.0.0` worked, so it might be worth trying.

``` diff
   services.ollama = {
     enable = true;
     acceleration = "rocm";
+    environmentVariables = {
+      HSA_OVERRIDE_GFX_VERSION = "11.0.0";
+    };
   };
```
