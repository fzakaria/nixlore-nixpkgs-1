From: "anthonyroussel" <anthonyroussel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/gns3-server: fix ubridge support
Date: Mon, 23 Sep 2024 18:46:47 +0000
Message-ID: <303442.rc1771923995@nixpkgs.nixlore.dev>
In-Reply-To: <303442.rc1770699177@nixpkgs.nixlore.dev>
References: <303442@nixpkgs.nixlore.dev> <303442.rc1770699177@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/303442#discussion_r1771923995
X-GitHub-Login: anthonyroussel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/gns3-server.nix b/nixos/modules/services/networking/gns3-server.nix
> @@ -227,14 +233,27 @@ in {
> [...]
> +        # Required for ubridge integration to work
> +        #
> +        # GNS3 needs to run SUID binaries (ubridge)
> +        # but NoNewPrivileges breaks execution of SUID binaries
> +        DynamicUser = lib.mkForce false;
> +        NoNewPrivileges = lib.mkForce false;
> +        RestrictSUIDSGID = lib.mkForce false;
> +        PrivateUsers = lib.mkForce false;

Thank you for your review! :)

We set this to false with `mkForce` because GNS3 is incompatible with these hardening flags.

I changed these flags to:

```suggestion
        DynamicUser = false;
        NoNewPrivileges = false;
        RestrictSUIDSGID = false;
        PrivateUsers = false;
```
