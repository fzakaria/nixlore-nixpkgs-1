From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/screen: change screenrc assertion to warning
Date: Sat, 09 Dec 2023 23:25:03 +0000
Message-ID: <272819.c1848779159@nixpkgs.nixlore.dev>
In-Reply-To: <272819@nixpkgs.nixlore.dev>
References: <272819@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/272819#issuecomment-1848779159
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Ma27 The module used to generate the screenrc file without respecting whether the module was enabled. Now that it's guarded behind `cfg.enable`, I think it would be reasonable to warn whoever might rely on the screenrc who has forgot to enable the module. However, making it impossible to configure the module without enabling it is also not good, as mentioned in Sandro's comment.
