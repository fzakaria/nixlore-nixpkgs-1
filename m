From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nushellPlugins.dbus: init at 0.10.0
Date: Thu, 22 Aug 2024 09:36:42 +0000
Message-ID: <333053.rc1726712255@nixpkgs.nixlore.dev>
In-Reply-To: <333053.patch.0aeeca6ba2bc@nixpkgs.nixlore.dev>
References: <333053@nixpkgs.nixlore.dev> <333053.patch.0aeeca6ba2bc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/333053#discussion_r1726712255
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/shells/nushell/plugins/default.nix b/pkgs/shells/nushell/plugins/default.nix
> @@ -1,10 +1,21 @@
> [...]
> +  IOKit,
> +  CoreFoundation,
> +  Foundation,
> +  Security,
> +  dbus,
> +}:
> +lib.makeScope newScope (
> +  self: with self; {

```suggestion
  self: {
```
this probably avoids the infinite recursion
