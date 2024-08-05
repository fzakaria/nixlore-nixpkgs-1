From: "abysssol" <abysssol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: services.ollama.rocmOverrideGfx not working as expected
Date: Mon, 05 Aug 2024 14:07:48 +0000
Message-ID: <332446.c2269169824@nixpkgs.nixlore.dev>
In-Reply-To: <332446@nixpkgs.nixlore.dev>
References: <332446@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/332446#issuecomment-2269169824
X-GitHub-Login: abysssol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I had to manually set `HSA_OVERRIDE_GFX_VERSION` before calling `ollama serve`

Why are you calling `ollama serve` when you're using the ollama service module? The service starts up an ollama server automatically.

You should be able to use this config:

``` nix
services.ollama = {
  enable = true;
  acceleration = "rocm";
  rocmOverrideGfx = "10.3.0";
};
```

Then just `ollama run` without having to run `ollama serve`, since systemd will start `ollama serve` for the service.

If you don't actually want to use this workflow and would rather run `ollama serve` yourself, then there is absolutely no need to use the ollama service module at all. If that is the case, you may be interested in me adding overrides to the ollama package to set environment variables in the wrapper script (which could also be utilized by the ollama module).

> I find this behavior useless because for the current version in the unstable channel, all environment variables have to be applied to the actual `ollama` command in order to be effective.

Are you sure? Could you point me to where the documentation states this?
Are you even connecting to the ollama service at all? It sounds to me from your previous comments that you are manually running `ollama serve` and connecting to that.

It is possible that I have misinterpreted you in some way. If that is the case, please do clarify.
