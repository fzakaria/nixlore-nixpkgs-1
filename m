From: "artur-sannikov" <artur-sannikov@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/gitea-actions-runner: error="unauthenticated: unregistered runner" unless .runner is deleted
Date: Tue, 24 Feb 2026 20:40:11 +0000
Message-ID: <408019.c3954612096@nixpkgs.nixlore.dev>
In-Reply-To: <408019@nixpkgs.nixlore.dev>
References: <408019@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/408019#issuecomment-3954612096
X-GitHub-Login: artur-sannikov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just interesting that on the first run:

```
 mkdir: created directory '/var/lib/gitea-runner/main'
rm: cannot remove '/var/lib/gitea-runner/main/.runner': No such file or directory
```

it actually tries to remove the the `.runner` file but I wonder why it does not do it.

@Gabgobie could you implement such module? Or maybe add the functionality to re-generate that file when you have time?

P.S. It tries to delete the file again when I manually restart the `gitea-runner` service:

```
 rm: cannot remove '/var/lib/gitea-runner/main/.runner': No such file or directory
```
