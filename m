From: "eljamm" <eljamm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixosTests.omnom: test snapshot workflow
Date: Mon, 30 Jun 2025 07:27:55 +0000
Message-ID: <420506.rc2174408731@nixpkgs.nixlore.dev>
In-Reply-To: <420506.patch.9208872b04d6@nixpkgs.nixlore.dev>
References: <420506@nixpkgs.nixlore.dev> <420506.patch.9208872b04d6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/420506#discussion_r2174408731
X-GitHub-Login: eljamm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/omnom.nix b/nixos/tests/omnom.nix
> @@ -26,17 +31,116 @@ in
> [...]
> +      login_url = match[1].replace("0.0.0.0", "127.0.0.1")
> +
> +      output = server.succeed("omnom create-token user addon")
> +      match = re.search(r"Token (.+?) created", output)
> +      assert match is not None, "Addon token not found"
> +      token = match[1]
> +
> +      server.succeed(f"selenium-script 'http://{login_url}' '{token}' '{url}'")

This verifies that a snapshot happened, but we don't know how it looks like. Can we also copy the snapshot to the test output?
