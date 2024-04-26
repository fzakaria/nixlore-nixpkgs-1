From: "LeSuisse" <LeSuisse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/pam: Use secure default for `sshAgentAuth.authorizedKeysFiles`
Date: Fri, 26 Apr 2024 18:50:46 +0000
Message-ID: <277626.c2079953322@nixpkgs.nixlore.dev>
In-Reply-To: <277626@nixpkgs.nixlore.dev>
References: <277626@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/277626#issuecomment-2079953322
X-GitHub-Login: LeSuisse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> [...] prevent a system admin from accidentally locking themselves out through misunderstanding the implications? Is there any way to make it crystal clear exactly which authorized keys will be affected on a system?

Unfortunately given that the root cause comes from a default setting with a wrong value I do not see a lot of options.

The probability of being locked out seems to be quite low:
* it requires that the system admin was relying on the behavior this PR is fixing
* the default value was kept
* `pam_ssh_agent_auth` is the only available way for local auth
* the system admin cannot rollback to the previous generation at boot

This is not ideal but keeping this footgun around is also not :/
