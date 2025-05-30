From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nohang: init at 0.2.0, nixos/nohang: init
Date: Fri, 30 May 2025 20:55:03 +0000
Message-ID: <409254.rc2116624256@nixpkgs.nixlore.dev>
In-Reply-To: <409254.patch.12c0a7fc520a@nixpkgs.nixlore.dev>
References: <409254@nixpkgs.nixlore.dev> <409254.patch.12c0a7fc520a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/409254#discussion_r2116624256
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/system/nohang.nix b/nixos/modules/services/system/nohang.nix
> @@ -0,0 +1,105 @@
> [...]
> +        PrivateTmp = true;
> +        DeviceAllow = "/dev/kmsg rw";
> +        DevicePolicy = "closed";
> +
> +        CapabilityBoundingSet = ''
> +          CAP_KILL CAP_IPC_LOCK CAP_SYS_PTRACE \
> +                    CAP_DAC_READ_SEARCH CAP_DAC_OVERRIDE CAP_AUDIT_WRITE CAP_SETUID CAP_SETGID \
> +                    CAP_SYS_RESOURCE CAP_SYSLOG'';

```suggestion
        CapabilityBoundingSet = [
          "CAP_KILL" 
          "CAP_IPC_LOCK"
          "CAP_SYS_PTRACE"
          "CAP_DAC_READ_SEARCH"
          "CAP_DAC_OVERRIDE"
          "CAP_AUDIT_WRITE"
          "CAP_SETUID"
          "CAP_SETGID"
          "CAP_SYS_RESOURCE"
          "CAP_SYSLOG"
        ];
```
The multiline string is a bit strangely formatted but we can use a multiline list here to not make the line super long and format it pretty.
