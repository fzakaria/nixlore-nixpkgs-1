From: "simaotwx" <simaotwx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: systemd-repart: documentation is incorrect about upstream options
Date: Fri, 14 Mar 2025 08:05:36 +0000
Message-ID: <389478.c2723927312@nixpkgs.nixlore.dev>
In-Reply-To: <389478@nixpkgs.nixlore.dev>
References: <389478@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/389478#issuecomment-2723927312
X-GitHub-Login: simaotwx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@C0Florent it could be an option, however, I don't know if the current implementation handles it correctly.

```nix
MountPoint = [ "/var/foo:subvol=foo" "/var/bar:subvol=bar" ]
```

Would need to transform into:

```
MountPoint=/var/foo:subvol=foo
MountPoint=/var/bar:subvol=bar
```

Edit:
It's not enough to change it. I get `error: evaluation aborted with the following error message: 'generators.mkValueStringDefault: lists not supported:`. So there is more work needed to be in accordance with upstream.
