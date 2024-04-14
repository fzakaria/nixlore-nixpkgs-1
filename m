From: "mattchrist" <mattchrist@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: freshrss: it returns `Error during context user init!`
Date: Sun, 14 Apr 2024 14:04:02 +0000
Message-ID: <303965.c2054071988@nixpkgs.nixlore.dev>
In-Reply-To: <303965@nixpkgs.nixlore.dev>
References: <303965@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/303965#issuecomment-2054071988
X-GitHub-Login: mattchrist
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@honnip I think this issue is happening because the default user isn't being created by the 'freshrss-config' service when authType none is specified.

I'll work on a PR to fix this shortly.

In the meanwhile, I think a workaround would be to start freshrss with authType form configured once, to initialize the default user, then switching to authType none afterwards.
