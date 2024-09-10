From: "Majiir" <Majiir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/pam: add pam_rssh support
Date: Tue, 10 Sep 2024 23:23:18 +0000
Message-ID: <336609.rc1752928284@nixpkgs.nixlore.dev>
In-Reply-To: <336609.patch.972976d903bb@nixpkgs.nixlore.dev>
References: <336609@nixpkgs.nixlore.dev> <336609.patch.972976d903bb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/336609#discussion_r1752928284
X-GitHub-Login: Majiir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/security/pam.nix b/nixos/modules/security/pam.nix
> @@ -1512,16 +1600,28 @@ in
> [...]
>          enable && lib.any (s: lib.hasPrefix "%h" s || lib.hasPrefix "~" s) authorizedKeysFiles)
>        ''config.security.pam.sshAgentAuth.authorizedKeysFiles contains files in the user's home directory.
>  
>          Specifying user-writeable files there result in an insecure configuration:
>          a malicious process can then edit such an authorized_keys file and bypass the ssh-agent-based authentication.
>          See https://github.com/NixOS/nixpkgs/issues/31611
> +      '' ++ lib.optional
> +      (with config.security.pam.rssh; enable && authorizedKeysFile != null && authorizedKeyCommand != null)

```suggestion
      (with config.security.pam.rssh; enable && authorizedKeysFile != null && authorizedKeysCommand != null)
```
