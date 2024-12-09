From: "niklaskorz" <niklaskorz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/conduwuit: init
Date: Mon, 09 Dec 2024 10:47:30 +0000
Message-ID: <353651.rc1875763829@nixpkgs.nixlore.dev>
In-Reply-To: <353651.rc1871652760@nixpkgs.nixlore.dev>
References: <353651@nixpkgs.nixlore.dev> <353651.rc1871652760@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353651#discussion_r1875763829
X-GitHub-Login: niklaskorz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/matrix/conduwuit.nix b/nixos/tests/matrix/conduwuit.nix
> @@ -0,0 +1,94 @@
> [...]
> +          environment.systemPackages = [
> +            (pkgs.writers.writePython3Bin "do_test" { libraries = [ pkgs.python3Packages.matrix-nio ]; } ''
> +              import asyncio
> +
> +              from nio import AsyncClient
> +
> +
> +              async def main() -> None:

Thanks, I'm updating the test with inspiration from other NixOS Matrix tests (mautrix-meta-postgres and appservice-irc), which log the Matrix responses and assert the respones type to not be an error.
