From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/networkmanager: split modemmanager into a separate module
Date: Tue, 17 Dec 2024 16:03:06 +0000
Message-ID: <316824.c2548874974@nixpkgs.nixlore.dev>
In-Reply-To: <316824@nixpkgs.nixlore.dev>
References: <316824@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/316824#issuecomment-2548874974
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sorry, forgot about this.

- Separate ModemManager module sounds reasonable – the NM module should never have gotten so big in the first place.
- The addition of Freedesktop maintainers are fine with me, though I will want to move the declarative NM config stuff out since I have no capacity to maintain that. But that can be done separately.
- `package` options should be acceptable in this case to reduce rebuilds, though not as critical as in the past now that NM is no longer a mass rebuild trigger through libproxy/webkitgtk.
- Still not sure about `enableDefaultPlugins` option design, might be better to split it into separate PR so that we can merge this one.
