From: "emhamm" <emhamm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] systemd: remove hardcoded ntp servers
Date: Fri, 15 Mar 2024 14:08:27 +0000
Message-ID: <295927.c1999748734@nixpkgs.nixlore.dev>
In-Reply-To: <295927@nixpkgs.nixlore.dev>
References: <295927@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/295927#issuecomment-1999748734
X-GitHub-Login: emhamm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@arianvp thanks for your reply and the link.

You are right, if the fallback ntp servers are not provided then a google timeserver fallback is in place and this is not what I intended. 
The added switch makes this configurable at build time, if set an empty string is provided to meson and no fallback servers are set, no noise in the logs about failed or timed out synchronizations.
This is now the desired behaviour.
