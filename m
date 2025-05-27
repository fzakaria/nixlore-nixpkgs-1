From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/nvidia-container-toolkit: allow to provide CSV files
Date: Tue, 27 May 2025 09:29:56 +0000
Message-ID: <401840.rc2108705632@nixpkgs.nixlore.dev>
In-Reply-To: <401840.patch.1948ad4bb5aa@nixpkgs.nixlore.dev>
References: <401840@nixpkgs.nixlore.dev> <401840.patch.1948ad4bb5aa@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/401840#discussion_r2108705632
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/hardware/nvidia-container-toolkit/cdi-generate.nix b/nixos/modules/services/hardware/nvidia-container-toolkit/cdi-generate.nix

I think I might have mentioned before but: imo a better approach is to export the relevant nixos option(s?) as JSON/TOML (using `(formats.json { }).generate`) and pass (environment, argv) that to a completely static script written in... scheme, lua, `pythonMinimal`, rust, go, whatever you prefer and whatever isn't completely screwed bootstrap-wise. Dynamically generated bash will eventually tire us
