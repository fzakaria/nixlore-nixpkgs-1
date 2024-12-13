From: "abysssol" <abysssol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Ollama CLI Can Access Files But API Endpoint Cannot
Date: Fri, 13 Dec 2024 09:28:11 +0000
Message-ID: <364455.c2540975126@nixpkgs.nixlore.dev>
In-Reply-To: <364455@nixpkgs.nixlore.dev>
References: <364455@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/364455#issuecomment-2540975126
X-GitHub-Login: abysssol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There's nothing stopping you from setting `ReadWritePaths` yourself, even if it's not re-exposed in `services.ollama`.

Simply add the following to your `configuration.nix` or other system config file:
``` nix
systemd.services.ollama.serviceConfig.ReadWritePaths = [
    "/home/user/.ollama"
    # other paths ...
];
```

The list will be automatically concatenated with any other instances of `systemd.services.ollama.serviceConfig.ReadWritePaths` set in any other files (such as the ollama service's module) unless you use `lib.mkForce`.
