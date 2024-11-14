From: "fidgetingbits" <fidgetingbits@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Correct password option docs and add related tests
Date: Thu, 14 Nov 2024 00:31:24 +0000
Message-ID: <310484.rc1841362473@nixpkgs.nixlore.dev>
In-Reply-To: <310484.rc1841075988@nixpkgs.nixlore.dev>
References: <310484@nixpkgs.nixlore.dev> <310484.rc1841075988@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/310484#discussion_r1841362473
X-GitHub-Login: fidgetingbits
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/config/users-groups.nix b/nixos/modules/config/users-groups.nix
> @@ -960,11 +966,14 @@ in {
> [...]
> +        `initialHashedPassword`, `hashedPassword`, `initialPassword`, `password`,
> +        & `hashedPasswordFile` set to a non-null value.
>          The options silently discard others by the order of precedence
>          given above which can lead to surprising results. To resolve this warning,
>          set at most one of the options above to a non-`null` value.
> +        NOTE: If `systemd.sysusers.enable = true;` then the the options and order
> +        of precedence are: `initialPassword`,  `initialHashedPassword`,
> +        & `hashedPasswordFile`.

The other two options aren't supported when using `systemd.sysusers.enable`. I changed that to use some other (hopefully more clear) wording from elsewhere. So should be addressed, but let me know if you still think it's too unclear.
