From: "dafitt" <dafitt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: homepage-dashboard: wrong layout order
Date: Wed, 20 Nov 2024 16:35:34 +0000
Message-ID: <357216.c2489063832@nixpkgs.nixlore.dev>
In-Reply-To: <357216@nixpkgs.nixlore.dev>
References: <357216@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/357216#issuecomment-2489063832
X-GitHub-Login: dafitt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

First, a huge thank you to both of you.

With your help @06kellyjac and after some testing, i was able to confirm that the `settings.yaml` file is valid. There are also no yaml errors in the log, even with `systemd.services.homepage-dashboard.environment.LOG_LEVEL = "debug";`.

Also, the website is shown correctly directly after a `nixos-rebuild`. But when i do a `systemctl restart homepage-dashboard.service` or after a full system restart the website gets broken. And that with both layouts. But again without any error messages in the logs.

I am not sure why this happens and what the cause is. Something must be so that the `/etc/homepage-dashboard/settings.yaml` file cannot be read (correctly) after a shutdown of `homepage-dashboard.service`.

I am currently on version `homepage-dashboard 0.8.13` on nixos-24.05. I will upgrade to nixos-24.11 soon with `homepage-dashboard 0.9.10`. I hope it will be fixed then.
