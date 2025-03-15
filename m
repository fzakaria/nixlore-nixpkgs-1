From: "ElvishJerricco" <ElvishJerricco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/profiles/base: support bcachefs
Date: Sat, 15 Mar 2025 08:44:45 +0000
Message-ID: <361461.rc1996671268@nixpkgs.nixlore.dev>
In-Reply-To: <361461.patch.5e2d52c43069@nixpkgs.nixlore.dev>
References: <361461@nixpkgs.nixlore.dev> <361461.patch.5e2d52c43069@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/361461#discussion_r1996671268
X-GitHub-Login: ElvishJerricco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/profiles/base.nix b/nixos/modules/profiles/base.nix
> @@ -45,8 +45,15 @@
> [...]
>      lib.optional (lib.meta.availableOn pkgs.stdenv.hostPlatform config.boot.zfs.package) "zfs";
>  
> +  # Might be required as a workaround for bcachefs bug
> +  # https://github.com/NixOS/nixpkgs/issues/32279#issuecomment-1093682970
> +  boot.postBootCommands = lib.optionalString (config.boot.supportedFilesystems.bcachefs or false) ''
> +    ${lib.getExe' pkgs.keyutils "keyctl"} link @u @s
> +  '';
> +

This is probably unwise, and only *kind of* a bug with bcachefs-tools: https://github.com/koverstreet/bcachefs-tools/issues/276

The issue is that `bcachefs unlock` defaults to adding the key to the user keyring, while `mount.bcachefs` searches the *session* keyring. Typically, the user keyring is linked into the session keyring (which is what `keyctl link @u @s` does). But not necessarily, so that a process can have a private session keyring. Linking the user keyring into the session keyring of PID 1 with `postBootCommands` is an unnecessary mixing of keyrings. Not to mention it won't work whenever we switch the ISO to systemd initrd.

There's a decent reason to put the key in the user keyring and search through the session keyring. By putting the key in the user keyring, it can be searched by any process of the same user. And by searching the session keyring, you can search both the session-specific keyring and the user keyring at the same time if the user keyring is linked into the session keyring like normal.

The reason this just works out of the box here: https://github.com/NixOS/nixpkgs/blob/8397e0fb2e5d047ffb3f4bf078c0b3d012317c19/nixos/modules/tasks/filesystems/bcachefs.nix#L97-L98

Is because systemd mount units get `KeyringMode=shared` by default, which means that they get a new session keyring but that keyring has the user keyring linked into it too. So the key is added to the user keyring by `bcachefs unlock`, and the mount unit implicitly has access to it.

There are a few ways to handle this better.

- The user can run `keyctl link @u @s` manually.
- The user can use `bcachefs unlock -k session`.
- We can add `pam_keyinit.so` to more contexts, like the `login` PAM service, so that more user sessions have this linkage by default.

Putting it in `postBootCommands` seems like the worst of the options to me.
