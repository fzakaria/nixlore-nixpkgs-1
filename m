From: "philpennock" <philpennock@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/nats: fix config validation to avoid check at build time
Date: Tue, 28 Jan 2025 20:47:08 +0000
Message-ID: <375886.c2620024315@nixpkgs.nixlore.dev>
In-Reply-To: <375886@nixpkgs.nixlore.dev>
References: <375886@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/375886#issuecomment-2620024315
X-GitHub-Login: philpennock
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Also, I don't know how ordering dependencies happen when doing a live update, to ensure that the systemd service does not try to restart before the step which generates the keys, but if inserting dependencies upon TLS material, would it be safer to add `ConditionPathExists=` directives to the systemd unit file, or to an override of it, so that systemd "knows" earlier on that it needs that file?  And perhaps a `Wants=` upon whatever is provisioning that TLS material?
