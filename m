From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] solana-agave: init at 2.1.21
Date: Mon, 21 Apr 2025 17:42:18 +0000
Message-ID: <394782.rc2052765010@nixpkgs.nixlore.dev>
In-Reply-To: <394782.patch.51ccfe27916a@nixpkgs.nixlore.dev>
References: <394782@nixpkgs.nixlore.dev> <394782.patch.51ccfe27916a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/394782#discussion_r2052765010
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/so/solana-agave/package.nix b/pkgs/by-name/so/solana-agave/package.nix
> @@ -0,0 +1,103 @@
> [...]
> +  # Caused by:
> +  #   process didn't exit successfully: `/build/source/target/x86_64-unknown-linux-gnu/release/deps/agave_ledger_tool-b8aca978c218ed51` (signal: 4, SIGILL: illegal instruction)
> +  # ```
> +  #
> +  # Almost certainly caused by the ledger-tool test calling `Command::cargo_bin` which assumes a good bit about the current environment.
> +  doCheck = false;
> +
> +  meta = with lib; {

```suggestion
  meta = {
```
