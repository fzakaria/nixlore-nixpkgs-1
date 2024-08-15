From: "yodaldevoid" <yodaldevoid@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/ups: run upsmon as non-root user "nutmon" by default
Date: Thu, 15 Aug 2024 02:38:31 +0000
Message-ID: <318630.c2290415392@nixpkgs.nixlore.dev>
In-Reply-To: <318630@nixpkgs.nixlore.dev>
References: <318630@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/318630#issuecomment-2290415392
X-GitHub-Login: yodaldevoid
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> So there's no permission errors resulting from that?

Nope, no issues. It even has access to a root-only password file at startup. I think configuration reloads without restarting upsmon don't work, but I don't really do those.

> I assumed it was running as root for a reason (permissions). If it's that easy to run as non-root, why don't we create that "nutmonitor" user in NixOS by default and have everyone use that? What's the use case for users to be able to run NUT as arbitrary user?

I can only make conjectures at this point, but I figure it was the easier thing at the time. If a user was generated and used, I know I would want a way to configure that (at least to turn it off to replace with my custom configured user). At that point, with how easy it is to generate users, why no just have the user do it themself.
