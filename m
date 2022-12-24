From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Switch to a different default builder language
Date: Sat, 24 Dec 2022 14:12:54 +0000
Message-ID: <295040.c1988794333@nixpkgs.nixlore.dev>
In-Reply-To: <295040@nixpkgs.nixlore.dev>
References: <295040@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/295040#issuecomment-1988794333
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Compatibility ideas

### Static environment variables

`direnv` has an interesting approach, supporting multiple shells by running bash "in isolation" so to speak and returning the relevant environment variables from that.

### Bash functions

Example: `wrapProgram`.
The can be wrapped into `$PATH` commands.

### Stateful bash functions

Example: hook registration.
These could be turned into an RPC interface. The RPC interface could wrap the existing bash-based logic (essentially a shell backdoor) or the stdenv interfaces could be ~ossified~ standardized into a well-defined api.
