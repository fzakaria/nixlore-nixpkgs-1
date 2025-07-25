From: "arunoruto" <arunoruto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/beszel: init
Date: Fri, 25 Jul 2025 12:15:00 +0000
Message-ID: <380731.rc2230937104@nixpkgs.nixlore.dev>
In-Reply-To: <380731.rc2205753314@nixpkgs.nixlore.dev>
References: <380731@nixpkgs.nixlore.dev> <380731.rc2205753314@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/380731#discussion_r2230937104
X-GitHub-Login: arunoruto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/monitoring/beszel-hub.nix b/nixos/modules/services/monitoring/beszel-hub.nix
> @@ -0,0 +1,108 @@
> [...]
> +        LockPersonality = true;
> +        NoNewPrivileges = true;
> +        PrivateDevices = true;
> +        PrivateTmp = true;
> +        PrivateUsers = true;
> +        ProtectClock = true;
> +        ProtectControlGroups = true;
> +        ProtectHome = true;

I just checked what the option means (some [reddit knowledge](https://www.reddit.com/r/linuxquestions/comments/chmmg5/systemd_protecthome_what_is_its_benefit/)), and I am not sure why we would give beszel access to the home folder(s)? Using `read-only` could be solving the symptom, but not the underlying problem in this case with your specific config or there is a more appropriate way to set this. Maybe try to set it to `tmpfs`, which emulates the folders, without actually providing access to them (if I am not mistaken).
