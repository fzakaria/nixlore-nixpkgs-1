From: "zimbatm" <zimbatm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] zerotier: add zerotier-systemd-manager AND corresponding service option
Date: Tue, 01 Jul 2025 11:28:19 +0000
Message-ID: <417102.rc2177337276@nixpkgs.nixlore.dev>
In-Reply-To: <417102.patch.e64f6b49ffa3@nixpkgs.nixlore.dev>
References: <417102@nixpkgs.nixlore.dev> <417102.patch.e64f6b49ffa3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/417102#discussion_r2177337276
X-GitHub-Login: zimbatm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/zerotierone.nix b/nixos/modules/services/networking/zerotierone.nix
> @@ -83,6 +97,16 @@ in
>            ln -s ${localConfFile} ${localConfFilePath}
>          '';
>  
> +      postStart = lib.optionalString cfg.generateSystemdNetworkdConfig ''
> +        # zerotier-systemd-manager requires http://localhost:9993 to be available,
> +        # which may take some short time.
> +
> +        sleep 5

A better approach would be to test for the port. In bash you can use the magic /dev/tcp namespace for that. Eg:
```sh
count=0
while [[ $count -lt 5 ]]; do
  if exec 5<>/dev/tcp/localhost/9993; then
    break
  fi
  sleep 1
  $((count++))
done
```
