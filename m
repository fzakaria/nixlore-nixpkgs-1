From: "LRFLEW" <LRFLEW@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ArchiSteamFarm: add --no-config-migrate run argument
Date: Mon, 23 Feb 2026 03:12:20 +0000
Message-ID: <287674.rc2838907392@nixpkgs.nixlore.dev>
In-Reply-To: <287674.rc1494477163@nixpkgs.nixlore.dev>
References: <287674@nixpkgs.nixlore.dev> <287674.rc1494477163@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/287674#discussion_r2838907392
X-GitHub-Login: LRFLEW
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/games/archisteamfarm.nix b/nixos/modules/services/games/archisteamfarm.nix
> @@ -193,7 +193,7 @@ in
>              Group = "archisteamfarm";
>              WorkingDirectory = cfg.dataDir;
>              Type = "simple";
> -            ExecStart = "${lib.getExe cfg.package} --no-restart --process-required --service --system-required --path ${cfg.dataDir}";
> +            ExecStart = "${lib.getExe cfg.package} --no-config-migrate --no-restart --process-required --service --system-required --path ${cfg.dataDir}";

I've been thinking about this since Archi's comment, and taking a second look at the service code, I have some thoughts on this.

> My advice would be to consider whether this is read-only input

The problem is, right now, the configs generated with `services.archisteamfarm.bots` are symlinked from the nix store, which **is** supposed to be read-only. The purpose of this PR was to prevent ASF from modifying the file inside the nix store, since that seems to a problem for nix. However, the issue with this currently is that there seems be a major push-pull between balancing Nix's declarative nature and immutable store with ASF's stateful configs and migration process.

Honestly, there does also seem to be a bit of a philosophy issue happening as well. ASF uses a "latest only support" model and doesn't provide non-breaking guarantees past a few releases, whereas Nix's reproducibility tries to support older builds more consistently, and has non-breaking guarantees for each 6-month stable release. This isn't entirely unique (IIRC, MongoDB has a similar non-breaking guarantee, and it's well supported in Nix), but it is something that does require attention.

I have a few ideas that could be used to fix this specific issue, though (listed in order that *I* think would be prefered):

1. Replace the symbolic links currently used in the setup script with copies, such as what we do with ASF.json. This would allow us to keep migration enabled without affecting the copies in the Nix store. With this, we could also create a tool / logging that notes any changes migration makes to the config file (excluding formatting changes) that can be used to check for potential upgrade issues.
2. We could add config validation to the Nix script, [similar to what Nix already does for Networkd configs](https://github.com/NixOS/nixpkgs/blob/f21ad3a79abfeeb6332b57886c28fd956a656b33/nixos/modules/system/boot/networkd.nix#L16). That way, when config values get renamed upstream, we can add our own warnings / errors indicating how users need to update their own configs to handle the migrations. This would ***significantly*** increase the maintenance work here, as it would require nixpkgs to keep up with each upstream update (which I've noticed has also been an issue for Networkd here, which is a significantly more used package), so as great of an option this is for Nix, it's probably not practical.
3. Add an option like `services.archisteamfarm.config-migration` to let the end-user control whether they want to enable migration. This would let users decide whether to enable it or disable it themselves. This would then be combined with an assert (or if combined with option 1, a warning) if both migration is enabled and bots are specified.

Let me know if you have any thoughts / feedback on these ideas. There's also the original idea of making migration simply conditional on not using declaritive bots, which is probably also still worth considering (though may need to be documented to avoid confusion when combined with non-declarative bots). I'll look to update this PR based on all of this when I have time.

Also, side note: does migration also impact `IPC.config`? If so, then we should also handle that with this PR, which will affect which options will be practical to use.
