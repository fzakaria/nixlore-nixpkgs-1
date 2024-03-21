From: "adamcstephens" <adamcstephens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Fix the update-lingering activation script to not fail when a user is removed
Date: Thu, 21 Mar 2024 17:26:49 +0000
Message-ID: <292847.rc1534340805@nixpkgs.nixlore.dev>
In-Reply-To: <292847.patch.8558d7b1ceb6@nixpkgs.nixlore.dev>
References: <292847@nixpkgs.nixlore.dev> <292847.patch.8558d7b1ceb6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/292847#discussion_r1534340805
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/config/users-groups.nix b/nixos/modules/config/users-groups.nix
> @@ -704,6 +704,11 @@ in {
>      in stringAfter [ "users" ] ''
>        if [ -e ${lingerDir} ] ; then
>          cd ${lingerDir}
> +        for user in ${lingerDir}/*; do
> +          if ! id "$user" >/dev/null 2>&1; then

You should not redirect stderr to /dev/null here, as it hides failures. This PR broke lingering for me. 

```
Mar 21 13:24:18 bank2 stage-2-init: id: '/var/lib/systemd/linger/*': no such user
Mar 21 13:24:18 bank2 stage-2-init: System has not been booted with systemd as init system (PID 1). Can't operate.
Mar 21 13:24:18 bank2 stage-2-init: Failed to connect to bus: Host is down
Mar 21 13:24:18 bank2 stage-2-init: Activation script snippet 'update-lingering' failed (123
```
