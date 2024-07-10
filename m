From: "arianvp" <arianvp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Feat/add syslog capabilities 4 opentelemetry collector
Date: Wed, 10 Jul 2024 09:23:48 +0000
Message-ID: <326068.c2219997917@nixpkgs.nixlore.dev>
In-Reply-To: <326068@nixpkgs.nixlore.dev>
References: <326068@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/326068#issuecomment-2219997917
X-GitHub-Login: arianvp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think adding `CAP_SYSLOG` is not the right thing. that's for logging *to* syslog. Not reading from the journal.   You need to add the DynamicUser to the `systemd-journald` and/or `adm` groups. We had the same issue with Grafana Alloy  (a fork/ competitor of otel-collector): https://github.com/NixOS/nixpkgs/pull/318306
