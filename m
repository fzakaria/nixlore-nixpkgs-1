From: "plebhash" <plebhash@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] lianad: init at 6.0
Date: Fri, 12 Jul 2024 19:11:33 +0000
Message-ID: <323696.rc1676360442@nixpkgs.nixlore.dev>
In-Reply-To: <323696.rc1668040772@nixpkgs.nixlore.dev>
References: <323696@nixpkgs.nixlore.dev> <323696.rc1668040772@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/323696#discussion_r1676360442
X-GitHub-Login: plebhash
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/lianad/package.nix b/pkgs/by-name/li/lianad/package.nix
> @@ -0,0 +1,73 @@
> [...]
> +    copyDesktopItems
> +    makeWrapper
> +  ];
> +
> +  buildInputs = [
> +    fontconfig
> +    systemd
> +  ];

> I'm curious about not needing systemd as an input. I recall it being required for USB devices to work at all (since it provides libudev). 

I wasn't aware of this requirement. If that is the case, then it's probably justified.

I was originally under the impression that this was an attempt to create an actual `systemd` service. But there's no unit files nor any service configurations, so it felt like something that was left off half finished.

But then it's probably a false alarm.

If you feel this is ok, let's get it merged!
