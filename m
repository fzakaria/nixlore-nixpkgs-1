From: "Redhawk18" <Redhawk18@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ollama 0.3.1 option for cuda no longer seems to be invoking the GPU
Date: Mon, 26 Aug 2024 16:45:07 +0000
Message-ID: <333123.c2310631569@nixpkgs.nixlore.dev>
In-Reply-To: <333123@nixpkgs.nixlore.dev>
References: <333123@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/333123#issuecomment-2310631569
X-GitHub-Login: Redhawk18
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @Redhawk18 you should try setting the `HSA_OVERRIDE_GFX_VERSION` variable. See [ollama's documentation](https://github.com/ollama/ollama/blob/main/docs/gpu.md#amd-radeon) for more information.
> 
> ```nix
> services.ollama = {
>   enable = true;
>   acceleration = "rocm";
> 
>   # if using a recent unstable
>   rocmOverrideGfx = "10.3.0";
>   # if using stable
>   environmentVariables.HSA_OVERRIDE_GFX_VERSION = "10.3.0";
> }
> ```

I get a core dump
> Error: llama runner process has terminated: signal: aborted (core dumped)

I should say I have a 5700xt and I'm on the 24.05 channel.
