From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] autobrr: init at 1.57.0
Date: Fri, 09 Feb 2024 23:19:13 +0000
Message-ID: <287593.rc1484885817@nixpkgs.nixlore.dev>
In-Reply-To: <287593.patch.468bfcc48610@nixpkgs.nixlore.dev>
References: <287593@nixpkgs.nixlore.dev> <287593.patch.468bfcc48610@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/287593#discussion_r1484885817
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/autobrr.nix b/nixos/modules/services/misc/autobrr.nix
> @@ -0,0 +1,70 @@
> [...]
> +      wantedBy = [ "multi-user.target" ];
> +
> +      serviceConfig = {
> +        Type = "simple";
> +        DynamicUser = true;
> +        StateDirectory = "autobrr";
> +        StateDirectoryMode = "0700";
> +        ExecStart = "${pkgs.autobrr}/bin/autobrr --config '${WorkingDirectory}'";

```suggestion
        ExecStart = "${lib.getExe pkgs.autobrr} --config '${WorkingDirectory}'";
```
