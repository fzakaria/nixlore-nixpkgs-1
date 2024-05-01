From: "abysssol" <abysssol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Ollama fails to detect amd gpu
Date: Wed, 01 May 2024 13:52:54 +0000
Message-ID: <308206.c2088497316@nixpkgs.nixlore.dev>
In-Reply-To: <308206@nixpkgs.nixlore.dev>
References: <308206@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/308206#issuecomment-2088497316
X-GitHub-Login: abysssol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Maybe it's worth trying to set `ROC_ENABLE_PRE_VEGA` in the ollama config, since the service has some sandboxing features enabled by default that could prevent `environment.variables` from having any effect. If that doesn't work, it may be necessary to modify the package derivation.

``` diff
   services.ollama = {
     enable = true;
     acceleration = "rocm";
+    environmentVariables = {
+      ROC_ENABLE_PRE_VEGA = "1";
+    };
   };
```
