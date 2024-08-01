From: "robryk" <robryk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] nixos/espanso: fix wayland problems due to missing capabilities
Date: Thu, 01 Aug 2024 19:58:09 +0000
Message-ID: <328890.c2263870808@nixpkgs.nixlore.dev>
In-Reply-To: <328890@nixpkgs.nixlore.dev>
References: <328890@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/328890#issuecomment-2263870808
X-GitHub-Login: robryk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Initial comment after a quick skim: why doesn't the capability get inherited by the child process? (I don't remember the inheritance rules by heart, and they are somewhat weird given that they're trying to handle a very weird model, but the wrappers execs the actual process and _that_ execs ends up preserving capabilities, so I would expect the next one to also do so.)

Concrete questions: do you know that this doesn't "just work" with wrappers?
