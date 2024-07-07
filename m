From: "cottand" <cottand@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/nomad: change dropPrivileges default to false
Date: Sun, 07 Jul 2024 20:29:00 +0000
Message-ID: <308703.c2212562573@nixpkgs.nixlore.dev>
In-Reply-To: <308703@nixpkgs.nixlore.dev>
References: <308703@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/308703#issuecomment-2212562573
X-GitHub-Login: cottand
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi @tylerjl

I understand where this comes from, I had a similar experience when I first deployed Nomad on NixOS. I am not sure about changing this, my reasoning follows:

You mention running as root is what upstream recommends. This is only partially true: Nomad clients should be run as root, but [Nomad servers should not](https://developer.hashicorp.com/nomad/docs/operations/nomad-agent#permissions).
> Nomad servers should be run with the lowest possible permissions. They need access to their own data directory and the ability to bind to their ports. You should create a nomad user with the minimal set of required privileges.

So when deploying a server, you would actually prefer `dropPrivileges = false`. This makes either setting 'wrong' in some scenario! So I do not think there is a single right choice here.

I did not create this option myself (I became a maintainer later) but if faced with this trade-off for the first time, I think I would make the same decision and choose least-privileges to be the default.

On top of this, changing the option would make existing Nomad servers that rely on this default less secure relatively silently.

Let me know what you think! Happy to see if the other maintainers have different opinions too.
