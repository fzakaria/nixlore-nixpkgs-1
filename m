From: "M0ustach3" <M0ustach3@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] nixos/crowdsec: init
Date: Sun, 09 Mar 2025 16:27:30 +0000
Message-ID: <387625.rc1986363826@nixpkgs.nixlore.dev>
In-Reply-To: <387625.rc1986125627@nixpkgs.nixlore.dev>
References: <387625@nixpkgs.nixlore.dev> <387625.rc1986125627@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/387625#discussion_r1986363826
X-GitHub-Login: M0ustach3
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/security/crowdsec.nix b/nixos/modules/services/security/crowdsec.nix
> @@ -0,0 +1,867 @@
> [...]
> +            ProtectKernelTunables = lib.mkDefault true;
> +            ProtectKernelModules = lib.mkDefault true;
> +            ProtectControlGroups = lib.mkDefault true;
> +            ProtectProc = lib.mkDefault "invisible";
> +            RestrictNamespaces = lib.mkDefault true;
> +            RestrictRealtime = lib.mkDefault true;
> +            RestrictSUIDSGID = lib.mkDefault true;
> +            ExecPaths = [ "/nix/store" ];

Yup totally right. I tried correcting this and setting ExecPaths and NoExecPaths with the binaries used for the systemd unit, but unfortunately, I wasn't able to make it work... If you have any idea on why it tells me `crowdsec.service: Failed to execute /nix/store/7s4i6c5c5bifc35p86j5jg1d0smfzm3p-crowdsec-1.6.5/bin/crowdsec: Permission denied` when putting this :

```nix
ExecPaths = [
  (lib.makeBinPath [ cfg.package ])
  (lib.makeBinPath [ setupScript ])
  (lib.makeBinPath [ pkgs.runtimeShellPackage ])
  (lib.makeBinPath [ cscli ])
  "/run/wrappers/bin/"
];
NoExecPaths = [
  "/"
];
```
