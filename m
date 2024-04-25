From: "pedorich-n" <pedorich-n@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/podman: Create real docker socket instead of symlink
Date: Thu, 25 Apr 2024 07:28:02 +0000
Message-ID: <305803.c2076546118@nixpkgs.nixlore.dev>
In-Reply-To: <305803@nixpkgs.nixlore.dev>
References: <305803@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/305803#issuecomment-2076546118
X-GitHub-Login: pedorich-n
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Actually, after the most recent system reboot I see the following error in `systemctl status podman.service`:
```
 podman[3787]: Error: wrong number of file descriptors for socket activation protocol (3 != 1)
```

`systemctl cat podman.socket` shows:
```
...
[Socket]
ListenStream=/run/podman/podman.sock
ListenStream=/run/docker.sock
SocketGroup=podman
```

🤔
