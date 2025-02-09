From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ollama: oneapi version support?
Date: Sun, 09 Feb 2025 16:45:45 +0000
Message-ID: <327999.c2646397491@nixpkgs.nixlore.dev>
In-Reply-To: <327999@nixpkgs.nixlore.dev>
References: <327999@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/327999#issuecomment-2646397491
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > is there a easy way to pull this package in for custom flakes, i'd like to get into gpu speedup on my system as cpu is just too slow for sensible usage
> 
> Yes I provide an overlay so you should in theory just be able to:
> 
> inputs.ollama.url = "github:MordragT/nixos";
> 
> ...
> 
> import nixpkgs { ... overlays = [ ollama.overlays.default ]; };
> 
> ...
>   services.ollama = {
>     enable = true;
>     package = pkgs.ollama-sycl;
>     environmentVariables = {
>       OLLAMA_INTEL_GPU = "1";
>     };
>     loadModels = [
>     ];
>   };
>   systemd.services.ollama.serviceConfig.MemoryDenyWriteExecute = lib.mkForce false;

I tried to use your overlay, but it messed up my Vscode install, and it didn't work either, same message as the previous user.
