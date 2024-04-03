From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/systemd-lib: fix restart/reloadTriggers when passing paths
Date: Wed, 03 Apr 2024 11:39:14 +0000
Message-ID: <298983.rc1549560976@nixpkgs.nixlore.dev>
In-Reply-To: <298983.patch.7862480ab015@nixpkgs.nixlore.dev>
References: <298983@nixpkgs.nixlore.dev> <298983.patch.7862480ab015@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/298983#discussion_r1549560976
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/release-notes/rl-2405.section.md b/nixos/doc/manual/release-notes/rl-2405.section.md
> @@ -276,6 +276,9 @@ The pre-existing [services.ankisyncd](#opt-services.ankisyncd.enable) has been m
>  
>  - Ada packages (libraries and tools) have been moved into the `gnatPackages` scope. `gnatPackages` uses the default GNAT compiler, `gnat12Packages` and `gnat13Packages` use the respective matching compiler version.
>  
> +- Paths provided as `restartTriggers` and `reloadTriggers` for systemd units will now be copied into the nix store to make the behavior consistent.
> +  Previously, `restartTriggers = [ ./config.txt ]` would either always trigger, or never trigger a restart depending on if the source was in a flake or not.

```suggestion
  Previously, `restartTriggers = [ ./config.txt ]` would either trigger too often, or too little.
```

It would not always trigger if you deploy the exact same closure twice, and didn't change your source checkout since then ;-)
