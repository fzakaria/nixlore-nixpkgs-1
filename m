From: "eljamm" <eljamm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixosTests.omnom: test snapshot workflow
Date: Tue, 01 Jul 2025 11:14:56 +0000
Message-ID: <420506.rc2177300661@nixpkgs.nixlore.dev>
In-Reply-To: <420506.rc2176823334@nixpkgs.nixlore.dev>
References: <420506@nixpkgs.nixlore.dev> <420506.rc2176823334@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/420506#discussion_r2177300661
X-GitHub-Login: eljamm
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

I don't know what was going on, but I reset the branch and re-applied the addon fix and now it's working.
