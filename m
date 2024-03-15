From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] systemd: remove hardcoded ntp servers
Date: Fri, 15 Mar 2024 14:21:09 +0000
Message-ID: <295927.c1999773234@nixpkgs.nixlore.dev>
In-Reply-To: <295927@nixpkgs.nixlore.dev>
References: <295927@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/295927#issuecomment-1999773234
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I still don't get what your goal is, and don't think adding more config knobs to the systemd derivation is the right way to go.

Why patching ntp servers out of systemd? If you don't want timesyncd to do NTP, simply disable it via NixOS configuration:
`services.timesyncd.enable`. If you want to set you own custom NTP servers, use `services.timesyncd.servers`.
