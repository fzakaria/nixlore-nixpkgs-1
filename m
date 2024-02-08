From: "pokon548" <pokon548@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dae: 0.4.0 -> 0.6.0rc2
Date: Thu, 08 Feb 2024 14:23:13 +0000
Message-ID: <287239.c1934228330@nixpkgs.nixlore.dev>
In-Reply-To: <287239@nixpkgs.nixlore.dev>
References: <287239@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/287239#issuecomment-1934228330
X-GitHub-Login: pokon548
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > > Does this version function properly on your device?
> >
> >
> > Yes, I had deployed `0.5.1` on one of my proxmox vm for more than a week, without any issues.
> > > it fails to filter connections effectively.
> >
> >
> > Did you means the [routing](https://github.com/daeuniverse/dae/blob/main/docs/zh/configuration/routing.md?rgh-link-date=2024-02-08T13%3A24%3A37Z) config will not works for you? If so, will try to reproduce on my vm (Seems also works fine for me).
>
> The manifestation is a connectivity check failure, as well as unsuccessful curl requests, it is unable to capture any connections from the host. Not only me find this issue. I'm trying to bisect commits. May need to add module options if there are changes that affect compatibility. FWIW the log of testing dae main HEAD: [pb.nyaw.xyz/pleasing-crayfish.txt](https://pb.nyaw.xyz/pleasing-crayfish.txt) and my config file [pb.nyaw.xyz/climbing-seahorse.txt](https://pb.nyaw.xyz/climbing-seahorse.txt).

<del>Comment out this line seems resolved the issue for me:</del>
> <del>udp_check_dns: 'dns.google.com:53,8.8.8.8,2001:4860:4860::8888'</del>

<del>Could you try to also comment out this line in your profile and see if the issue gone for you?</del>

My bad, seems the actual issue comes with this parameter:
> auto_config_firewall_rule

If I set this option to `false`, then I could reproduce consistent result just like yours. However if setting it to `true`, then the issue disappeared immediately. Not sure why this would cause the issue.
Config file: https://fars.ee/xn0d.
