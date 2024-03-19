From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/mycelium: init
Date: Tue, 19 Mar 2024 15:34:50 +0000
Message-ID: <296949.rc1530626538@nixpkgs.nixlore.dev>
In-Reply-To: <296949.patch.b82a5ef76415@nixpkgs.nixlore.dev>
References: <296949@nixpkgs.nixlore.dev> <296949.patch.b82a5ef76415@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/296949#discussion_r1530626538
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/mycelium.nix b/nixos/modules/services/networking/mycelium.nix
> @@ -0,0 +1,124 @@
> [...]
> +        RestrictRealtime = true;
> +        SystemCallArchitectures = "native";
> +        SystemCallFilter = [ "@system-service" "~@privileged @keyring" ];
> +        ExecStart = lib.concatStringsSep " " ([
> +          (lib.getExe cfg.package)
> +          (if (cfg.keyFile != null) then
> +            "--key-file \${CREDENTIALS_DIRECTORY}/keyfile" else
> +            "--key-file %S/mycelium/key"

```suggestion
            "--key-file %S/mycelium/key.bin"
```

That's the default according to their [example systemd unit](https://github.com/threefoldtech/mycelium/blob/f113c0b1e9c9c29c56c6486dae74013a46982e0e/systemd/mycelium.service#L15).

We should be careful not to change this, as it'll create new keys (and IPs)
