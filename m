From: "abysssol" <abysssol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/ollama: allow default environment variables to be overriden
Date: Sun, 07 Apr 2024 23:47:39 +0000
Message-ID: <301461.c2041649584@nixpkgs.nixlore.dev>
In-Reply-To: <301461@nixpkgs.nixlore.dev>
References: <301461@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/301461#issuecomment-2041649584
X-GitHub-Login: abysssol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I would rather add nixos options to override `HOME` and `OLLAMA_MODELS`, and keep the config options the only way to set those values.

So `configuration.nix` would contain:
``` nix
services.ollama = {
  enable = true;
  home = "/home/foo";
  models = "/path/to/ollama/models";
};
```

If there are no objections to this, I'll create the pull request implementing it.
