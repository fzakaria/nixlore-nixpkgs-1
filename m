From: "mjm" <mjm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] sabnzbd: module settings, secrets management
Date: Sat, 17 Jan 2026 00:45:34 +0000
Message-ID: <416165.c3762394954@nixpkgs.nixlore.dev>
In-Reply-To: <416165@nixpkgs.nixlore.dev>
References: <416165@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/416165#issuecomment-3762394954
X-GitHub-Login: mjm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I suspect this change is breaking my setup. Specifically, it's eating my existing settings in sabnzbd.ini. I think the pre-start script ends up emptying the file before it gets to read from it. I think it needs to write to a temporary file that is not part of `files`, and then move that to the right location after.
