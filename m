From: "Slabity" <Slabity@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: NetworkManager doesn't start on boot
Date: Thu, 26 Dec 2024 22:53:39 +0000
Message-ID: <368262.c2563150304@nixpkgs.nixlore.dev>
In-Reply-To: <368262@nixpkgs.nixlore.dev>
References: <368262@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/368262#issuecomment-2563150304
X-GitHub-Login: Slabity
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I now wonder why things like sshd don't have wants set. And then I also wonder what's the reason for starting the network stack not directly with multi-user.target when there are lots of units that depend on networking 🤔

SSH should probably depend on `network.target`, but not necessarily dependent on NetworkManager itself.

It looks like the reason the `multi-user.target` was removed is because you shouldn't need to wait for the network to be up at all before you're able to log into the console.

I *think* we want something like this:

```nix
systemd.services.NetworkManager = {
  wants = [ "network-pre.target" ];
  wantedBy = [ "network.target" ];
};
```

This ensures that NetworkManager doesn't start until after `network-pre.target` is done, doesn't block logins dependent on `multi-user.target`, and still allow services like `sshd` to rely on `network.target`.

EDIT: The above doesn't seem to work. Not sure why, but I still need to manually start NetworkManager *or* start `network-online.target` for it to work properly.

Not sure what the solution is.
