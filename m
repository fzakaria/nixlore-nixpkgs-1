From: "networkException" <networkException@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/wireguard-networkd: fix loading pre shared keys for peers without a custom name
Date: Sat, 28 Dec 2024 23:09:43 +0000
Message-ID: <368684.rc1899033291@nixpkgs.nixlore.dev>
In-Reply-To: <368684.rc1898946235@nixpkgs.nixlore.dev>
References: <368684@nixpkgs.nixlore.dev> <368684.rc1898946235@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/368684#discussion_r1899033291
X-GitHub-Login: networkException
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/wireguard-networkd.nix b/nixos/modules/services/networking/wireguard-networkd.nix
> @@ -22,14 +22,16 @@ let
> [...]
> -  inherit (lib.strings) hasInfix;
> +  inherit (lib.strings) hasInfix replaceStrings;
>    inherit (lib.trivial) flip pipe;
>  
>    removeNulls = filterAttrs (_: v: v != null);
>  
> -  privateKeyCredential = interfaceName: "wireguard-${interfaceName}-private-key";
> +  escapeCredentialName = input: replaceStrings [ "\\" ] [ "_" ] input;

I've spent a few hours debugging systemd, there are two sites ([in `config_parse_load_credential`](https://github.com/systemd/systemd/blob/80797bbb919b3ccde4e51b349f3ca70c1157053e/src/core/load-fragment.c#L4883) and [in `exec_context_deserialize`](https://github.com/systemd/systemd/blob/80797bbb919b3ccde4e51b349f3ca70c1157053e/src/core/execute-serialize.c#L3769), which get invoked in that order) that would need an additional flag (probably [`EXTRACT_RETAIN_ESCAPE`](https://github.com/systemd/systemd/blob/80797bbb919b3ccde4e51b349f3ca70c1157053e/src/basic/extract-word.h#L14)) to not treat substrings starting with a `\` in credential names as escape sequences. With this modification c1eb3b68f8fdbc5e5f17fe9ef069206d4d5ad422 could be dropped.

I'm planning to submit a patch, it is not clear if supporting this is even wanted however.
