From: "ghpzin" <ghpzin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: python311Packages.wandb
Date: Sun, 20 Oct 2024 18:22:13 +0000
Message-ID: <349691.c2425167937@nixpkgs.nixlore.dev>
In-Reply-To: <349691@nixpkgs.nixlore.dev>
References: <349691@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/349691#issuecomment-2425167937
X-GitHub-Login: ghpzin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Seems like `wandb` is one of its dependencies, just not direct.
```text
nix why-depends /nix/store/2n2psa3qx3shxxfsm5jjf4vqm97v7xlc-aider-chat-0.59.0.drv /nix/store/xx
g3z59j59asswpr12zlf3mq1qh91r6i-python3.11-wandb-0.16.0.drv

/nix/store/2n2psa3qx3shxxfsm5jjf4vqm97v7xlc-aider-chat-0.59.0.drv
└───/nix/store/5xgkbcjfq1aqn08m9z5zmkrd5b58p0pw-python3.11-llama-index-core-0.11.16.drv
    └───/nix/store/3g70cj2nsj7l09qg61bjkhmhayj16gga-python3.11-spacy-3.8.2.drv
        └───/nix/store/1m7ffm984n5d42k37cp8ym2y7gjwlz99-python3.11-spacy-loggers-1.0.5.drv
            └───/nix/store/xxg3z59j59asswpr12zlf3mq1qh91r6i-python3.11-wandb-0.16.0.drv
```
