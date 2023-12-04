From: "Kranzes" <Kranzes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] {nixos/sshx, nixosTests.sshx}: init
Date: Mon, 04 Dec 2023 19:47:50 +0000
Message-ID: <271948.rc1414413124@nixpkgs.nixlore.dev>
In-Reply-To: <271948.rc1414319452@nixpkgs.nixlore.dev>
References: <271948@nixpkgs.nixlore.dev> <271948.rc1414319452@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/271948#discussion_r1414413124
X-GitHub-Login: Kranzes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/sshx.nix b/nixos/modules/services/networking/sshx.nix
> @@ -0,0 +1,157 @@
> [...]
> +
> +      signingSecret = lib.mkOption {
> +        type = types.nullOr types.path;
> +        default = null;
> +        example = "/etc/sshx/secret";
> +        description = lib.mdDoc ''
> +          Secret used for signing session tokens.
> +          The file must be in the format of 'SSHX_SECRET=<THE_ACTUAL_SECRET>'.

I don't that benefits us much. I'd rather add support for reading from a file in sshx-server's source code.
