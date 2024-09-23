From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/gns3-server: fix ubridge support
Date: Mon, 23 Sep 2024 01:05:12 +0000
Message-ID: <303442.rc1770699177@nixpkgs.nixlore.dev>
In-Reply-To: <303442.patch.c1104aee4de8@nixpkgs.nixlore.dev>
References: <303442@nixpkgs.nixlore.dev> <303442.patch.c1104aee4de8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/303442#discussion_r1770699177
X-GitHub-Login: Aleksanaa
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

Why are these using `lib.mkForce`? If users have to change them to adapt their needs, do they have to use `lib.mkVmOverride`? Just `false` would be okay.
