From: "yurrriq" <yurrriq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: kubernetes-helmPlugins.helm-secrets: depends on non-free vault package
Date: Wed, 26 Jun 2024 21:26:44 +0000
Message-ID: <309976.c2192653479@nixpkgs.nixlore.dev>
In-Reply-To: <309976@nixpkgs.nixlore.dev>
References: <309976@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/309976#issuecomment-2192653479
X-GitHub-Login: yurrriq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've just tried a modified helm-secrets derivation, removing all references to `vault`, against a repo that uses helm-secrets (with AWS KMS backend) and it worked fine. I then switched the config to point use a Vault backend, and that also worked. Note that I used `nix run nixpkgs-unfree#vault login` to get a token, but assuming `~/.vault-token` exists or the env var `VAULT_TOKEN` is set somehow, it seems `helm-secrets` doesn't need a `vault` binary at runtime at all. So, I suggest we drop the dependency.
