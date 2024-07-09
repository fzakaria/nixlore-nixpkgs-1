From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] ollama: smaller cuda plus minor simplifications
Date: Tue, 09 Jul 2024 17:56:53 +0000
Message-ID: <324659.rc1670948210@nixpkgs.nixlore.dev>
In-Reply-To: <324659.rc1670596585@nixpkgs.nixlore.dev>
References: <324659@nixpkgs.nixlore.dev> <324659.rc1670596585@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/324659#discussion_r1670948210
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/ollama.nix b/nixos/tests/ollama.nix
> @@ -32,6 +32,7 @@ in
>      };
>  
>      cuda = { ... }: {
> +      nixpkgs.config.allowUnfree = true;

> What's wrong with the current ofborg?

It's just the risk aversity regarding the official infra and the unfree. Another issue might be, ofborg won't be able to substitute cuda stuff using the official cache.

That said, Ofborg's build outputs aren't redistributed, and we could in principle make Ofborg use the nix-community cache, so I'm not sure if there's any policy or decision regarding Ofborg specifically. And eitherways if there is one, now's a good time to reconsider.

But yeah I think this change involves more parties that must be made aware of the change and consulted with...
