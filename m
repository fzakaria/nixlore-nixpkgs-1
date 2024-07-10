From: "phozzy" <phozzy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Feat/add syslog capabilities 4 opentelemetry collector
Date: Wed, 10 Jul 2024 09:45:39 +0000
Message-ID: <326068.c2220043001@nixpkgs.nixlore.dev>
In-Reply-To: <326068@nixpkgs.nixlore.dev>
References: <326068@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/326068#issuecomment-2220043001
X-GitHub-Login: phozzy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I think adding `CAP_SYSLOG` is not the right thing. that's for logging _to_ syslog. Not reading from the journal. You need to add the DynamicUser to the `systemd-journald` and/or `adm` groups. We had the same issue with Grafana Alloy (a fork/ competitor of otel-collector): #318306

@arianvp Oh... That's a good suggestion. Was not certain that `SupplementaryGroups` can do the trick. Will change my PR then.
