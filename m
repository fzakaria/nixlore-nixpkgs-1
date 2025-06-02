From: "misuzu" <misuzu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/encrypted-dns-server: init
Date: Mon, 02 Jun 2025 17:41:15 +0000
Message-ID: <411530.rc2121789729@nixpkgs.nixlore.dev>
In-Reply-To: <411530.patch.c5488e952915@nixpkgs.nixlore.dev>
References: <411530@nixpkgs.nixlore.dev> <411530.patch.c5488e952915@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/411530#discussion_r2121789729
X-GitHub-Login: misuzu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/encrypted-dns-server.nix b/nixos/modules/services/networking/encrypted-dns-server.nix
> @@ -0,0 +1,130 @@
> [...]
> +        RestrictAddressFamilies = [
> +          "AF_INET"
> +          "AF_INET6"
> +        ];
> +        RestrictNamespaces = true;
> +        RestrictRealtime = true;
> +        RuntimeDirectory = "encrypted-dns-server";
> +        StateDirectory = "encrypted-dns-server";

```suggestion
        StateDirectory = "encrypted-dns-server";
        WorkingDirectory = "/var/lib/encrypted-dns-server";
```
