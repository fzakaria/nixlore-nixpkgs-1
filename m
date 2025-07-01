From: "Prince213" <Prince213@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixosTests.omnom: test snapshot workflow
Date: Tue, 01 Jul 2025 08:34:10 +0000
Message-ID: <420506.rc2176835379@nixpkgs.nixlore.dev>
In-Reply-To: <420506.rc2176823334@nixpkgs.nixlore.dev>
References: <420506@nixpkgs.nixlore.dev> <420506.rc2176823334@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/420506#discussion_r2176835379
X-GitHub-Login: Prince213
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/omnom.nix b/nixos/tests/omnom.nix
> @@ -26,17 +31,131 @@ in
> [...]
> +      login_url = match[1].replace("0.0.0.0", "127.0.0.1")
> +
> +      output = server.succeed("omnom create-token user addon")
> +      match = re.search(r"Token (.+?) created", output)
> +      assert match is not None, "Addon token not found"
> +      token = match[1]
> +
> +      server.succeed(f"selenium-script 'http://{login_url}' '{token}' '{service_url}'")

This needs https://github.com/NixOS/nixpkgs/pull/421398, can you try if it works on top of that?
