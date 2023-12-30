From: "nicoonoclaste" <nicoonoclaste@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/pam: Use secure default for `sshAgentAuth.authorizedKeysFiles`
Date: Sat, 30 Dec 2023 21:48:40 +0000
Message-ID: <277626.rc1438725269@nixpkgs.nixlore.dev>
In-Reply-To: <277626.rc1438441063@nixpkgs.nixlore.dev>
References: <277626@nixpkgs.nixlore.dev> <277626.rc1438441063@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/277626#discussion_r1438725269
X-GitHub-Login: nicoonoclaste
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

Right.  I'll try and think of a more-explicit wording, thanks  <3
