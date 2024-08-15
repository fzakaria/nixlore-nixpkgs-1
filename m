From: "abysssol" <abysssol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/ollama: move `loadModels` script into a separate service
Date: Thu, 15 Aug 2024 17:55:31 +0000
Message-ID: <334903.c2291859037@nixpkgs.nixlore.dev>
In-Reply-To: <334903@nixpkgs.nixlore.dev>
References: <334903@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/334903#issuecomment-2291859037
X-GitHub-Login: abysssol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Wondering if we could instead call the API in `ExecStartPost`, which would prevent delaying the startup of ollama.

I think I prefer a separate service even if it's not strictly necessary since it can be restarted by `nixos-rebuild` independently of `ollama.service`. Thus it can immediately begin downloading any new models whenever `loadModels` is changed without having to restart `ollama.service` as well.
