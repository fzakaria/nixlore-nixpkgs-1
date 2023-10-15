From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Resurrect ddclient
Date: Sun, 15 Oct 2023 21:56:53 +0000
Message-ID: <261241.rc1359956984@nixpkgs.nixlore.dev>
In-Reply-To: <261241.patch.d5b573520470@nixpkgs.nixlore.dev>
References: <261241@nixpkgs.nixlore.dev> <261241.patch.d5b573520470@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/261241#discussion_r1359956984
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/ddclient.nix b/nixos/modules/services/networking/ddclient.nix
> @@ -0,0 +1,234 @@
> [...]
> +      serviceConfig = {
> +        DynamicUser = true;
> +        RuntimeDirectoryMode = "0700";
> +        inherit RuntimeDirectory;
> +        inherit StateDirectory;
> +        Type = "oneshot";
> +        ExecStartPre = "!${pkgs.writeShellScript "ddclient-prestart" preStart}";
> +        ExecStart = "${lib.getBin cfg.package}/bin/ddclient -file /run/${RuntimeDirectory}/ddclient.conf";

```suggestion
        ExecStart = "${lib.getExe cfg.package} -file /run/${RuntimeDirectory}/ddclient.conf";
```
FYI
