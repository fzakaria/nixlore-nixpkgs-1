From: "arianvp" <arianvp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] amazon-ssm-agent: add the system's software to the path
Date: Thu, 19 Sep 2024 06:47:30 +0000
Message-ID: <342947.c2360128125@nixpkgs.nixlore.dev>
In-Reply-To: <342947@nixpkgs.nixlore.dev>
References: <342947@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/342947#issuecomment-2360128125
X-GitHub-Login: arianvp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The problem is that ssm by default executes `/bin/sh` and also doesn't spawn a login shell 

You can at least change the shell in the AWS console to bash and that fixes the path issue too I think.

I wish ssm was a bit more well behaved. It also doesn't integrate with PAM and thus misses logind session management etc
