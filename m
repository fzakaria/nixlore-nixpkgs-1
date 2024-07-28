From: "xzfc" <xzfc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Add Collabora Online
Date: Sun, 28 Jul 2024 23:26:57 +0000
Message-ID: <330708.rc1694358205@nixpkgs.nixlore.dev>
In-Reply-To: <330708.rc1694346333@nixpkgs.nixlore.dev>
References: <330708@nixpkgs.nixlore.dev> <330708.rc1694346333@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/330708#discussion_r1694358205
X-GitHub-Login: xzfc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/collabora-online.nix b/nixos/modules/services/web-apps/collabora-online.nix
> @@ -0,0 +1,1638 @@
> [...]
> +            default = true;
> +            description = ''Allow/deny client IP address for POST(REST).'';
> +          };
> +
> +          hosts = lib.mkOption {
> +            type = lib.types.listOf lib.types.str;
> +            default = [
> +              ''192\.168\.[0-9]{1,3}\.[0-9]{1,3}'' # ............ The IPv4 private 192.168 block as plain IPv4 dotted decimal addresses.

These would require double backslashes.
```nix
''192\.168\.[0-9]{1,3}\.[0-9]{1,3}'' == "192\\.168\\.[0-9]{1,3}\\.[0-9]{1,3}"
"192\.168\.[0-9]{1,3}\.[0-9]{1,3}" == "192.168.[0-9]{1,3}.[0-9]{1,3}"
```
