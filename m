From: "cmspam" <cmspam@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Incus: does not include openvswitch in path
Date: Thu, 22 Feb 2024 11:48:34 +0000
Message-ID: <290427.c1959286969@nixpkgs.nixlore.dev>
In-Reply-To: <290427@nixpkgs.nixlore.dev>
References: <290427@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/290427#issuecomment-1959286969
X-GitHub-Login: cmspam
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Thanks! Sounds like you have a workaround until this can get fixed in the module.
> 
> I'm not quite sure why your bridge is being removed when the container is stopped. You could try creating a bridge instead, but then it looks like you should be setting `bridge.driver` https://linuxcontainers.org/incus/docs/main/reference/network_bridge/#network-bridge
> 
> I tried to test this, but creating an ovs bridge yields:
> 
> ```
> ─❯ incus network create test1 --type=bridge bridge.driver=openvswitch
> Error: open /proc/sys/net/ipv6/conf/test1/disable_ipv6: no such file or directory
> ```

I think it is because that ovs bridge doesn't exist yet.
If you just attach a pre-existing ovs bridge to the container, it will work.

Regular linux bridges defined with the nixos configuration also have the same disappearing problem, but with networkmanager work fine.
