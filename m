From: "malikwirin" <malikwirin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: No DNS inside podman containers of gitea-actions-runner
Date: Sun, 08 Sep 2024 10:35:24 +0000
Message-ID: <340479.c2336633859@nixpkgs.nixlore.dev>
In-Reply-To: <340479@nixpkgs.nixlore.dev>
References: <340479@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/340479#issuecomment-2336633859
X-GitHub-Login: malikwirin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I am extremely confident that this is because you set `networking.nameservers = [ "127.0.0.1" "::1" ];` which `podman` discards because `127.0.0.1` in the container is the container itself and not your host's nameserver.
> 
> You can configure different nameservers just for `podman`. Please refer to its documentation instead.

When outputting the content of /etc/resolv.conf inside the container I get the following.
```
search dns.podman
nameserver 10.89.1.1
options edns0 trust-ad
```

So it tries to use the dns server of the host propably.
Do I maybe have to open the port for it from the host to the podman network?

But at the same time I don't have dns problems when running a container as my normal user.
