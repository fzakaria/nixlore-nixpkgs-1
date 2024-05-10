From: "lucasew" <lucasew@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/{boinc,guix}: Use exec to start the payload binary of the service
Date: Fri, 10 May 2024 16:45:23 +0000
Message-ID: <297526.c2104920168@nixpkgs.nixlore.dev>
In-Reply-To: <297526@nixpkgs.nixlore.dev>
References: <297526@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/297526#issuecomment-2104920168
X-GitHub-Login: lucasew
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This is a definite improvement. However I'm wondering why we don't just use systemd's `ExecStart` directly. What is the purpose of using a script if no shell features seem to be used? I'm confident this is at least true for boinc but didn't look at guix.

I think it's because of that path option that sets up PATH for the service, and for services that take multiple lines. Basically convenience.

If it's just one command the overhead is basically zero if one uses this exec tip.
