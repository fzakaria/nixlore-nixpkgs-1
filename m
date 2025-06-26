From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pritunl-client: Add optional wireguard support
Date: Thu, 26 Jun 2025 22:07:50 +0000
Message-ID: <419665.rc2170117259@nixpkgs.nixlore.dev>
In-Reply-To: <419665.patch.4e3a2b850b29@nixpkgs.nixlore.dev>
References: <419665@nixpkgs.nixlore.dev> <419665.patch.4e3a2b850b29@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/419665#discussion_r2170117259
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pr/pritunl-client/package.nix b/pkgs/by-name/pr/pritunl-client/package.nix
> @@ -17,6 +17,8 @@
>    iproute2,
>    openvpn,
>    electron,
> +  wireguard-tools,
> +  withWireguard ? true,

This could simplify the logic further down and allow users to override the behaviour on exotic platorms
```suggestion
  withWireguard ? stdenv.hostPlatform.isLinux,
```
