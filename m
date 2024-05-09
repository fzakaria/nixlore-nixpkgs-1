From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/borgbackup: add an option to ignore warnings
Date: Thu, 09 May 2024 18:39:08 +0000
Message-ID: <310199.rc1595836684@nixpkgs.nixlore.dev>
In-Reply-To: <310199.rc1594690797@nixpkgs.nixlore.dev>
References: <310199@nixpkgs.nixlore.dev> <310199.rc1594690797@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/310199#discussion_r1595836684
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/backup/borgbackup.nix b/nixos/modules/services/backup/borgbackup.nix
> @@ -33,13 +33,26 @@ let
>      }
>      trap on_exit EXIT
>  
> +    borgWrapper () {
> +      set +e
> +      borg "$@"
> +      local result=$?
> +      set -e

I was thinking about the interaction between the module shell code and the pre/post hook shell code provided by the user, which I think run in the same process. I haven't looked closely, but I'm always cautious about these stateful operations.

Yes, variables defined in sub-shells stay in the sub-shell process, but I was thinking about something like .... hm, you're right, that's difficult to get right with subshells/without parent variables. But how about

```
# either errexit state works with this code, so we don't have to set it at all
#set -e
#set +e

echo "pre-borg"
(exit 1) && rc=$? || rc=$?   # simulate borg exit code
echo "post-borg rc=$rc"
```
