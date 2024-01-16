From: "Enzime" <Enzime@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [WIP] Test nixos-rebuild --build-host
Date: Tue, 16 Jan 2024 06:54:36 +0000
Message-ID: <281130.c1893164412@nixpkgs.nixlore.dev>
In-Reply-To: <281130@nixpkgs.nixlore.dev>
References: <281130@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/281130#issuecomment-1893164412
X-GitHub-Login: Enzime
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@roberth looks like to me it's failing when copying the closure from builder to target which is because the target's host key needs to known on the builder's side

I think ideally we would run `-t` on all SSH commands as when given a TTY SSH will prompt for unknown host keys
