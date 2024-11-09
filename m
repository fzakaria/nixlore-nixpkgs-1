From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/hypridle: hypridle incorrectly starts on other DEs as it is wantedBy `graphical-session.target`
Date: Sat, 09 Nov 2024 01:21:49 +0000
Message-ID: <347651.c2465966456@nixpkgs.nixlore.dev>
In-Reply-To: <347651@nixpkgs.nixlore.dev>
References: <347651@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/347651#issuecomment-2465966456
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> hypridle needs `WAYLAND_DISPLAY`. Usually this is guaranteed by `After=graphical-session.target`, but since you want it before that, there needs to be another `After` that is still ordered after compositor's unit. It's either compositor's unit itself, or an intermediary target.

That was what I intended to do using `after = [ "wayland-wm@Hyprland.service" ];`. That should work, right?

I should probably also make it a `Requisite=` though.

> `background.slice` is canonical, `background-graphical.slice` is uwsm-specific (nested in `background.slice` because of name, dashes have special meaning), it also receives deactivation actions.

I see, thanks.

The systemd documentation on this is a bit ...sparse. What does it actually do in terms of cgroup settings?  
It's unrelated to this but I've been wanting to effectively curb a background process (compilation) so that it cannot cause latency spikes for any other process but `CPUSchedulingPolicy` of `batch` or `idle` seemingly didn't help with "foreground" latency at all, only throughput.
