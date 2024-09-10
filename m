From: "Majiir" <Majiir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/pam: add pam_rssh support
Date: Tue, 10 Sep 2024 23:26:08 +0000
Message-ID: <336609.r2294169549@nixpkgs.nixlore.dev>
In-Reply-To: <336609@nixpkgs.nixlore.dev>
References: <336609@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/336609#pullrequestreview-2294169549
X-GitHub-Login: Majiir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Is there anything I should improve, so that this can be merged?

Something that could be improved is adopting [RFC0042](https://github.com/NixOS/rfcs/blob/master/rfcs/0042-config-option.md) freeform options. For example, see https://github.com/NixOS/nixpkgs/pull/276106 for how `security.pam.u2f` was converted. It's not a blocker for merging since we can always rename the options later, but it will reduce confusion for users if the options start out with the right names. (For example, instead of `security.pam.rssh.authorizedKeysFile`, we would have `security.pam.rssh.settings.auth_key_file`.)
