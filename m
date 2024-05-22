From: "lf-" <lf-@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos-rebuild: capture the switch output to the journal
Date: Wed, 22 May 2024 20:02:23 +0000
Message-ID: <287968.rc1610576826@nixpkgs.nixlore.dev>
In-Reply-To: <287968.patch.39ca961146f1@nixpkgs.nixlore.dev>
References: <287968@nixpkgs.nixlore.dev> <287968.patch.39ca961146f1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/287968#discussion_r1610576826
X-GitHub-Login: lf-
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/activation/capture-pty-to-journal.sh b/nixos/modules/system/activation/capture-pty-to-journal.sh
> @@ -0,0 +1,21 @@
> [...]
> +# terminal while still logging the output regardless. This is split into a
> +# helper script to cleanly deal with shell quoting.
> +#
> +# This has been checked by some manual testing that this works fine even if the
> +# journal has exploded or does not exist, such as in a container, chroot or
> +# such cases.
> +
> +LABEL=${LABEL:-nixos-rebuild}

```suggestion
LABEL="${LABEL:-nixos-rebuild}"
```
