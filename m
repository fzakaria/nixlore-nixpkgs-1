From: "ElvishJerricco" <ElvishJerricco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/systemd-boot-builder: Allow characters like before
Date: Tue, 13 Aug 2024 21:47:20 +0000
Message-ID: <334473.c2287195743@nixpkgs.nixlore.dev>
In-Reply-To: <334473@nixpkgs.nixlore.dev>
References: <334473@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/334473#issuecomment-2287195743
X-GitHub-Login: ElvishJerricco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Well, `systemd-boot` would only bug out if it *should* be doing boot counting, but there's a `+` in the name. So that limits the scope. So maybe we go with the more complicated regex, and have the assertion only if boot counting is enabled. Everything will continue working the way it did before boot counting if you don't have it enabled, including `+` in the name, because the regex would accept names the same way as before. Though I guess the regex will have to only include the `(\+\d(-\d)?)?` part if boot counting is enabled, or else we'd break on specialisation names like `foo+3`.
