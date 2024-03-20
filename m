From: "JManch" <JManch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] broadcast-box: init at 0-unstable-2025-06-04
Date: Wed, 20 Mar 2024 21:52:08 +0000
Message-ID: <288443.c2010704856@nixpkgs.nixlore.dev>
In-Reply-To: <288443@nixpkgs.nixlore.dev>
References: <288443@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/288443#issuecomment-2010704856
X-GitHub-Login: JManch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've made some changes to the module including:

- Systemd hardening
- The status API is now disabled by default because it exposed stream keys
- The `nat1To1Ip` and `includePublicIpInNat1To1Ip` options have been renamed to `nat.ip` and `nat.autoConfigure` (which is now `true` by default to match the upstream docker compose config)
- Added the new `tcpMux.force` option
- Added an example to the `stunServers` option
- Various wording improvements

I've also exposed the NixOS test in the package with `passthru.tests`.
