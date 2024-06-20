From: "abysssol" <abysssol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-24.05] ollama: remove rocblas override
Date: Thu, 20 Jun 2024 23:36:00 +0000
Message-ID: <321335.c2181721760@nixpkgs.nixlore.dev>
In-Reply-To: <321335@nixpkgs.nixlore.dev>
References: <321335@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/321335#issuecomment-2181721760
X-GitHub-Login: abysssol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I originally added the tensile overrides because ollama was otherwise unable to detect my gpu by default. I had to set `HSA_OVERRIDE_GFX_VERSION` to get ollama to use rocm. I'd guess that's what you'll have to do as well.

I think setting  `HSA_OVERRIDE_GFX_VERSION="11.0.0"` would work for the RX 7900 XTX. See [ollama's docs](https://github.com/ollama/ollama/blob/main/docs/gpu.md#amd-radeon) for more details.

Try adding this to ollama's config, or set `HSA_OVERRIDE_GFX_VERSION` directly in your shell, as applicable:
``` diff
services.ollama = {
  enable = true;
  acceleration = "rocm";
+  environmentVariables = {
+    HSA_OVERRIDE_GFX_VERSION = "11.0.0";
+  };
};
```
