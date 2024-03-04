From: "siph" <siph@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: ollama and ollama-webui as NixOS modules
Date: Mon, 04 Mar 2024 23:40:43 +0000
Message-ID: <273556.c1977659429@nixpkgs.nixlore.dev>
In-Reply-To: <273556@nixpkgs.nixlore.dev>
References: <273556@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/273556#issuecomment-1977659429
X-GitHub-Login: siph
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ollama is up-to-date in nixpkgs and you can enable GPU support with the `acceleration` value:
https://github.com/NixOS/nixpkgs/blob/c7f550a8beaac97d98f63963fa2328b6537c8932/pkgs/tools/misc/ollama/default.nix#L21-L22

For example, you can install `ollama` with `rocm` support using `home-manager` like this:
```nix
home.packages = with pkgs; [
  (ollama.override { acceleration = "rocm"; })
];

```

There is also a nice flake here: https://github.com/abysssol/ollama-flake/

I'm using an old revision of that flake that supports my old GPU in combination with the web-ui running in a container.
