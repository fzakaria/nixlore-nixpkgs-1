From: "ElvishJerricco" <ElvishJerricco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/systemd-boot-builder: Allow characters like before
Date: Tue, 13 Aug 2024 21:50:16 +0000
Message-ID: <334473.c2287199419@nixpkgs.nixlore.dev>
In-Reply-To: <334473@nixpkgs.nixlore.dev>
References: <334473@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/334473#issuecomment-2287199419
X-GitHub-Login: ElvishJerricco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Actually, no, *regardless* of any of this, you just can't have a specialisation name that ends in a valid boot count. That *will* screw up systemd-boot. So that must actually be a bug we've had all along. So yea, we can use a better regex, and we can assert that with systemd-boot enabled, you're not allowed to have a specialisation whose name ends in a valid boot count.
