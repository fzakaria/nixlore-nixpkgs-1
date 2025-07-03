From: "sergei1152" <sergei1152@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ollama-cuda: works with only subset of GPU CUDA architectures supported by ollama, not documented anywhere
Date: Thu, 03 Jul 2025 18:20:51 +0000
Message-ID: <421775.c3033162091@nixpkgs.nixlore.dev>
In-Reply-To: <421775@nixpkgs.nixlore.dev>
References: <421775@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/421775#issuecomment-3033162091
X-GitHub-Login: sergei1152
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm getting the same thing after doing a nix flake update. Not sure why, maybe it also upgraded my driver from 565 -> 575? I'm running a gtx 1070ti and ollama was working before and now it gives me the same seg fault you listed. 

Do you know how to apply the patch if you're using the ollama service module? You can specify the package for ollama but not sure how ollama-cuda gets used internally and wether overriding that would even work.

My config is something like this:
```
  services.ollama = {
    enable = true;
    # Optional: preload models, see https://ollama.com/library
    loadModels = ["llama3.2:3b" "llama3.1:8b" "deepseek-r1:1.5b" "deepseek-r1:8b" "gemma3:4b" "qwen3:8b"];
    acceleration = "cuda";

    host = "0.0.0.0";
    port = serviceMapping.ollama.port;
    environmentVariables = {
      OLLAMA_ORIGINS = "*";
    };

    package = pkgs-unstable.ollama;
   }

```
