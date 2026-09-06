From: "nanoyaki" <nanoyaki@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] suwayomi-server: refactor + 2.1.1867 -> 2.4.2373; suwayomi-webui: init at 20260929.01
Date: Sun, 06 Sep 2026 03:14:59 +0000
Message-ID: <560397.rc3942806060@nixpkgs.nixlore.dev>
In-Reply-To: <560397.patch.649b7f1b814e@nixpkgs.nixlore.dev>
References: <560397@nixpkgs.nixlore.dev> <560397.patch.649b7f1b814e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/560397#discussion_r3942806060
X-GitHub-Login: nanoyaki
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20260906031459.dZniudo7vfZwTb0f6AxRlJFFp3W8-YVRCJH-iL1__Xc@z>

> diff --git a/nixos/tests/suwayomi-server.nix b/nixos/tests/suwayomi-server.nix
> @@ -24,7 +23,14 @@ in
> [...]
> +
> +        # We have to wait since suwayomi-webui tries
> +        # to download it's webui even if it's bundled.
> +        # That process runs parallel to the actual
> +        # startup and therefore the bundled webui
> +        # won't get extracted and served until it
> +        # failed to download 3 times.
> +        machine.wait_until_succeeds("curl --fail http://127.0.0.1:1234/", 15)

I always thought this to be a silly workaround. I don't know how to improve this, so if you feel like it and have the time you might want to look into ways to solve this
