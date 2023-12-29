From: "Majiir" <Majiir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/pam: Use secure default for `sshAgentAuth.authorizedKeysFiles`
Date: Fri, 29 Dec 2023 23:31:01 +0000
Message-ID: <277626.rc1438441063@nixpkgs.nixlore.dev>
In-Reply-To: <277626.patch.bd6966bc4a56@nixpkgs.nixlore.dev>
References: <277626@nixpkgs.nixlore.dev> <277626.patch.bd6966bc4a56@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/277626#discussion_r1438441063
X-GitHub-Login: Majiir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/release-notes/rl-2405.section.md b/nixos/doc/manual/release-notes/rl-2405.section.md
> @@ -39,6 +39,11 @@ The pre-existing [services.ankisyncd](#opt-services.ankisyncd.enable) has been m
> 
> +- The `pam_ssh_agent_auth(8)` module now trusts files listed in `security.pam.sshAgentAuth.authorizedKeysFiles`,
> +  defaulting to `/etc/ssh/authorized_keys.d/%u` only; previously, the set of trusted `authorized_keys` files wasn't
> +  configurable and included `~/.ssh/authorized_keys` **which is insecure**:
> +  see [#31611](https://github.com/NixOS/nixpkgs/issues/31611).
> +

On one hand, this note could make it more obvious that upgrading could cause a user to lose access to anything protected by `pam_ssh_agent_auth`. On the other hand, they could always boot up an earlier configuration.
