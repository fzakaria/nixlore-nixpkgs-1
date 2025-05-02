From: "oxzi" <oxzi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/services.prometheus.alertmanagerIrcRelay: fix `network-online.target`
Date: Fri, 02 May 2025 19:14:14 +0000
Message-ID: <403118.r2812733543@nixpkgs.nixlore.dev>
In-Reply-To: <403118@nixpkgs.nixlore.dev>
References: <403118@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/403118#pullrequestreview-2812733543
X-GitHub-Login: oxzi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> evaluation warning: alertmanager-irc-relay.service is ordered after 'network-online.target' but doesn't depend on it

Based on the reported error shouldn't adding a

```
wants = [ "network-online.target" ];
```

more likely solve this issue? As also proposed in #282795?
