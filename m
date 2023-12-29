From: "Majiir" <Majiir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/pam: Add option for ssh-agent auth's trusted authorized_keys files
Date: Fri, 29 Dec 2023 23:24:28 +0000
Message-ID: <277620.rc1438440114@nixpkgs.nixlore.dev>
In-Reply-To: <277620.patch.9ed1423dcf61@nixpkgs.nixlore.dev>
References: <277620@nixpkgs.nixlore.dev> <277620.patch.9ed1423dcf61@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/277620#discussion_r1438440114
X-GitHub-Login: Majiir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/security/pam.nix b/nixos/modules/security/pam.nix
> @@ -1472,6 +1472,15 @@ in
> [...]
>  
> +    warnings = optional
> +      (with lib; with config.security.pam.sshAgentAuth; enable -> any (hasPrefix "%h") authorizedKeysFiles)
> +      ''config.security.pam.sshAgentAuth.authorizedKeysFiles contains files in the user's home directory.
> +
> +        This is an insecure configuration, as a malicious actor who gained code-execution as the user
> +        can then edit the trusted authorized_keys file and thus bypass the ssh-agent-based authentication.
> +        See https://github.com/NixOS/nixpkgs/issues/31611

This explanation would be helpful in the `authorizedKeysFile` description, since users could end up using a user-writable path that doesn't trigger this warning.
