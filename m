From: "anoadragon453" <anoadragon453@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] sillytavern: init at 1.11.5
Date: Mon, 26 Feb 2024 23:48:50 +0000
Message-ID: <287908.rc1503450300@nixpkgs.nixlore.dev>
In-Reply-To: <287908.patch.3f57efd27607@nixpkgs.nixlore.dev>
References: <287908@nixpkgs.nixlore.dev> <287908.patch.3f57efd27607@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/287908#discussion_r1503450300
X-GitHub-Login: anoadragon453
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/si/sillytavern/package.nix b/pkgs/by-name/si/sillytavern/package.nix
> @@ -0,0 +1,117 @@
> [...]
> +
> +  chmod +rw -R $_config_dir/optdiff
> +
> +  echo "Entering SillyTavern..."
> +  cd "$_config_dir/opt"
> +  echo "Starting SillyTavern..."
> +
> +  node ./server.js

> Hello @anoadragon453, can you test if this now works?

Here is what I was getting when attempting to run this package:

```
➜ nix shell github:aikooo7/nixpkgs/add-sillytavern#sillytavern

➜ sillytavern                                          
Cleaning up fusemount
fusermount: bad mount point /home/user/.config/sillytavern/opt: No such file or directory
Fuse mounting of /home/user/.config/sillytavern/optdiff and /nix/store/prya4yj7hrhccbhgj7qvawmryqlgr8wy-sillytavern-1.11.4/bin/../share/sillytavern to /home/user/.config/sillytavern/opt
If  automatic unmounting fails, run this command:
fusermount -zu /home/user/.config/sillytavern/opt
Creating /home/user/.config/sillytavern/optdiff/public/user/images/
Creating /home/user/.config/sillytavern/optdiff/default/
Entering SillyTavern...
Starting SillyTavern...
/nix/store/prya4yj7hrhccbhgj7qvawmryqlgr8wy-sillytavern-1.11.4/bin/sillytavern: line 43: node: command not found
Cleaning up fusemount
```

However, upon additionally running `nix shell nixpkgs#nodejs`, running `sillytavern` works as expected!

To have `node` in your wrapper script, I believe you'll need to make `node` available in the user's environment.

```suggestion
  ${pkgs.nodejs}/bin/node ./server.js
```

This might work?
