From: "kylechui" <kylechui@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] logiops: 0.2.3 -> 0.3.3
Date: Tue, 05 Mar 2024 23:44:34 +0000
Message-ID: <289701.c1979823901@nixpkgs.nixlore.dev>
In-Reply-To: <289701@nixpkgs.nixlore.dev>
References: <289701@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/289701#issuecomment-1979823901
X-GitHub-Login: kylechui
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'll do some more investigating to see if it's a real issue; one of my friends pointed out that there might be some sort of `while true` loop that is waiting for a device to connect to, but isn't actually doing any real work (and so isn't actually affecting performance).

EDIT: Seems like it causes actual performance issues; I'll open up a new PR to revert 0.2.3 to the default.
