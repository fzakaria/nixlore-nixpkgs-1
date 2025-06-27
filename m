From: "amezin" <amezin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/bash: reset title bar when logging out from remote NixOS system
Date: Fri, 27 Jun 2025 09:19:17 +0000
Message-ID: <394498.c3012317898@nixpkgs.nixlore.dev>
In-Reply-To: <394498@nixpkgs.nixlore.dev>
References: <394498@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/394498#issuecomment-3012317898
X-GitHub-Login: amezin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This broke Vagrant a bit. `\e]0;\a` gets appended to program output, and parsing then fails [here](https://github.com/hashicorp/vagrant/blob/c70e8ab32cd3505637e3ada6de589758bf4fbf92/plugins/communicators/ssh/communicator.rb#L874). Maybe the same checks as in `promptInit` are needed here too?
