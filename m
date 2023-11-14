From: "joser93" <joser93@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Docker socket location in /run/user?
Date: Tue, 14 Nov 2023 09:06:36 +0000
Message-ID: <265419.c1809803643@nixpkgs.nixlore.dev>
In-Reply-To: <265419@nixpkgs.nixlore.dev>
References: <265419@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/265419#issuecomment-1809803643
X-GitHub-Login: joser93
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@NickCao Thanks for the reply.

Indeed, I wanted to use rootless configuration using the official documentation https://nixos.wiki/wiki/Docker, and checking the DOCKER_HOST variable, I find out that actually signs it incorrectly.

```
echo $DOCKER_HOST
unix:///run/user/0/docker.sock
```

Still, this configuration I had it since gen 1, didn't encounter this issue on that time and can't find a way to rollback the situation. The only clue that I have, is that loginctl might do something or I might did something wrong with my user configuration that for some reason, the docker_host that wants to reach, is not properly assigned.
