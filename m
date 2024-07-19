From: "ElvishJerricco" <ElvishJerricco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: systemd-stage-1/plymouth: Password prompt takes a long time to appear
Date: Fri, 19 Jul 2024 21:51:26 +0000
Message-ID: <266804.c2240268442@nixpkgs.nixlore.dev>
In-Reply-To: <266804@nixpkgs.nixlore.dev>
References: <266804@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/266804#issuecomment-2240268442
X-GitHub-Login: ElvishJerricco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@misuzu That's interesting; that change seems to resolve an issue where `simpledrm` takes *too long* to be initialized, which is not at all what we're seeing here. In NixOS, `simpledrm` isn't used *at all* at first unless you pass `plymouth.use-simpledrm` on the cmdline, which is why it waits 8 seconds to fall back to it. The issue they describe in that merge request says that even simpledrm was timing out and it was falling all the way back to text mode.
